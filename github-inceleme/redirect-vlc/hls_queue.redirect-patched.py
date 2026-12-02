#!/usr/bin/env python3
import os
import re
import json
import time
import math
import glob
import http.client
import shutil
import threading
import urllib.request
import urllib.error
from collections import deque
from urllib.parse import urljoin, urlsplit, unquote
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BASE = os.path.dirname(os.path.abspath(__file__))
MUSIC = "/sdcard/Music"
RUNS = os.path.join(BASE, "runs")
SEG_DIR = os.path.join(RUNS, "live")
MANIFEST = os.path.join(BASE, "live.m3u8")
LOG = os.path.join(BASE, "hls_queue_live.log")

PORT = 8090
KEEP_BEHIND = 3
POLL_INTERVAL = 1
TIMEOUT = 30

FILES = {
    "live": os.path.join(MUSIC, "Channels.m3u"),
    "movies": os.path.join(MUSIC, "movies.m3u"),
    "series": os.path.join(MUSIC, "series.m3u"),
}

DEFAULT_CHANNEL = {
    "name": "Mevcut Çalışan Yayın",
    "group": "Test Yayını",
    "logo": "",
    "url": "http://92.5.166.217/atv",
    "headers": {"User-Agent": "Mozilla/5.0"},
    "kind": "live",
    "index": 0,
}

lock = threading.RLock()
segments = deque()
library = {"live": [], "movies": [], "series": []}

generation = 0
local_sequence = 0
played_sequence = 0
active_item = None
active_kind = None
active_mode = "none"
ready = False
vod_complete = False
downloader_running = False
last_error = ""

# İki HLS indirme işçisi için ortak durum
claimed_sequences = set()
pending_segments = {}
source_next_sequence = None
segment_file_counter = 0
WORKER_INTERVALS = (3, 5)

os.makedirs(SEG_DIR, exist_ok=True)


log_file_lock = threading.Lock()

def log(message):
    stamp = time.strftime("[%Y-%m-%d %H:%M:%S]")
    message = re.sub(
        r"(https?://[^\\s?]+)\\?[^\\s]+",
        r"\\1?[GIZLENDI]",
        str(message),
        flags=re.I
    )
    line = stamp + " " + message
    print(line, flush=True)
    try:
        with log_file_lock:
            with open(LOG, "a", encoding="utf-8") as f:
                f.write(line + "\\n")
                f.flush()
    except Exception as exc:
        print("[LOG DOSYA HATASI]", type(exc).__name__, flush=True)


def clean_segments():
    os.makedirs(SEG_DIR, exist_ok=True)
    for pattern in ("seg_*.ts", "seg_*.ts.part"):
        for path in glob.glob(os.path.join(SEG_DIR, pattern)):
            try:
                os.remove(path)
            except OSError:
                pass
    for path in (MANIFEST, MANIFEST + ".tmp"):
        try:
            os.remove(path)
        except FileNotFoundError:
            pass


def get_attr(line, key):
    match = re.search(
        r'(?:^|[\s,])' + re.escape(key) + r'="([^"]*)"',
        line,
        re.I
    )
    return match.group(1) if match else ""


def parse_m3u(path, kind):
    result = []
    current = None

    with open(path, "r", encoding="utf-8-sig", errors="replace") as f:
        lines = f.read().splitlines()

    for raw in lines:
        line = raw.strip()
        if not line:
            continue

        if line.startswith("#EXTINF"):
            title = line.split(",", 1)[1].strip() if "," in line else ""

            current = {
                "name": title or get_attr(line, "tvg-name") or "İsimsiz",
                "group": get_attr(line, "group-title") or "Grupsuz",
                "logo": get_attr(line, "tvg-logo"),
                "url": "",
                "headers": {},
                "kind": kind,
            }
            continue

        if current is None:
            continue

        if line.startswith("#EXTVLCOPT:"):
            option = line[len("#EXTVLCOPT:"):]
            if "=" not in option:
                continue

            key, value = option.split("=", 1)
            key = key.strip().lower()
            value = value.strip()

            if key == "http-user-agent":
                current["headers"]["User-Agent"] = value
            elif key == "http-origin":
                current["headers"]["Origin"] = value
            elif key in ("http-referrer", "http-referer"):
                current["headers"]["Referer"] = value
            elif key == "http-cookie":
                current["headers"]["Cookie"] = value
            continue

        if line.startswith("#"):
            continue

        if not line.startswith(("http://", "https://")):
            current = None
            continue

        current["url"] = line
        current["index"] = len(result)
        result.append(current)
        current = None

    return result


def load_library():
    global library

    new_library = {}

    for kind, path in FILES.items():
        if not os.path.isfile(path):
            raise RuntimeError("Liste bulunamadı: " + path)

        items = parse_m3u(path, kind)
        new_library[kind] = items
        log(f"[LİSTE] {kind}: {len(items)} kayıt")

    if not new_library["live"]:
        raise RuntimeError("Canlı TV listesi boş.")

    # Eski çalışan adres listede yoksa ekle.
    if not any(x["url"] == DEFAULT_CHANNEL["url"] for x in new_library["live"]):
        item = dict(DEFAULT_CHANNEL)
        item["index"] = len(new_library["live"])
        new_library["live"].insert(0, item)

    library = new_library


def is_current(token):
    with lock:
        return token == generation


def request_open(url, headers=None, referer=None, extra_headers=None, timeout=TIMEOUT):
    request_headers = {
        "User-Agent": "Mozilla/5.0",
        "Accept": "*/*",
        "Connection": "close",
    }

    if headers:
        request_headers.update(headers)

    if referer and not request_headers.get("Referer"):
        request_headers["Referer"] = referer

    if extra_headers:
        request_headers.update(extra_headers)

    req = urllib.request.Request(url, headers=request_headers)
    return urllib.request.urlopen(req, timeout=timeout)


def request_bytes(url, headers=None, referer=None):
    with request_open(url, headers, referer) as response:
        data = response.read()
        return data, response.geturl(), response.headers.get("Content-Type", "")



def detect_mode(item):
    url = item["url"]
    path = urlsplit(url).path.lower()
    # OTOMATIK YAYIN TÜRÜ ALGILAMA
    # Redirect sonrası son adresi ve gerçek içerik imzasını kontrol et.
    try:
        request_headers = dict(item.get("headers") or {})
        request_headers.setdefault("User-Agent", "Mozilla/5.0")
        request_headers["Range"] = "bytes=0-4095"

        request = urllib.request.Request(url, headers=request_headers)

        with urllib.request.urlopen(request, timeout=8) as response:
            sample = response.read(4096)
            content_type = response.headers.get("Content-Type", "").lower()
            final_url = response.geturl()
            final_path = urlsplit(final_url).path.lower()

        sample_text = sample.lstrip(b"\xef\xbb\xbf \t\r\n").lower()

        if sample_text.startswith(b"#extm3u"):
            return "hls"

        if "mpegurl" in content_type or final_path.endswith(".m3u8"):
            return "hls"

        if "video/mp2t" in content_type or "mp2t" in content_type:
            return "ts"

        # MPEG-TS senkronizasyon baytlarını kontrol et.
        ts_found = False
        for offset in range(min(188, len(sample))):
            if (
                offset + 376 < len(sample)
                and sample[offset] == 0x47
                and sample[offset + 188] == 0x47
                and sample[offset + 376] == 0x47
            ):
                ts_found = True
                break

        if ts_found:
            return "ts"

        if final_path.endswith(".ts"):
            return "ts"

        if final_path.endswith((
            ".mkv", ".mp4", ".m4v", ".avi", ".mov",
            ".wmv", ".flv", ".webm", ".mpg", ".mpeg",
            ".mp3", ".aac", ".ogg", ".m4a"
        )):
            return "media"

    except Exception:
        # Erişim engeli veya zaman aşımında mevcut uzantı/fallback
        # kontrolleri çalışmaya devam eder.
        pass


    if path.endswith(".m3u8"):
        return "hls"

    if path.endswith(".ts"):
        return "ts"

    media_extensions = (
        ".mkv", ".mp4", ".m4v", ".avi", ".mov",
        ".wmv", ".flv", ".webm", ".mpg", ".mpeg",
        ".mp3", ".aac", ".ogg", ".m4a"
    )

    if path.endswith(media_extensions):
        return "media"

    # Film ve dizi kayıtlarında hiçbir zaman dosyanın
    # tamamını tür algılamak için indirme.
    if item.get("kind") in ("movies", "series"):
        return "media"

    # Uzantısız canlı yayınlarda yalnızca küçük bir örnek oku.
    with request_open(
        url,
        item.get("headers"),
        timeout=15
    ) as response:
        first = response.read(8192)
        content_type = response.headers.get("Content-Type", "").lower()

    stripped = first.lstrip()

    if (
        stripped.startswith(b"#EXTM3U")
        or b"#EXTINF:" in first
        or "mpegurl" in content_type
    ):
        return "hls"

    if first and first[0] == 0x47 and len(first) >= 188:
        return "ts"

    if any(x in content_type for x in (
        "video/", "audio/", "application/octet-stream"
    )):
        return "media"

    raise RuntimeError("Yayın türü algılanamadı: " + content_type)


def parse_playlist(text, playlist_url):
    text = text.lstrip("\ufeff")
    lines = text.splitlines()

    if "#EXT-X-KEY" in text:
        for line in lines:
            if line.startswith("#EXT-X-KEY:") and "METHOD=NONE" not in line:
                raise RuntimeError("Şifreli HLS yayını desteklenmiyor.")

    if "#EXT-X-MAP:" in text:
        raise RuntimeError("Bu HLS yayını fMP4 segment kullanıyor.")

    media_sequence = 0
    match = re.search(r"#EXT-X-MEDIA-SEQUENCE\s*:\s*(\d+)", text)
    if match:
        media_sequence = int(match.group(1))

    sequence = media_sequence
    duration = None
    entries = []

    for raw in lines:
        line = raw.strip()
        if not line:
            continue

        if line.startswith("#EXTINF:"):
            try:
                duration = float(line.split(":", 1)[1].split(",", 1)[0])
            except Exception:
                duration = 10.0
            continue

        if line.startswith("#EXT-X-BYTERANGE"):
            raise RuntimeError("HLS BYTERANGE desteklenmiyor.")

        if line.startswith("#"):
            continue

        if duration is not None:
            entries.append({
                "sequence": sequence,
                "duration": max(0.1, duration),
                "url": urljoin(playlist_url, line),
            })
            sequence += 1
            duration = None

    return entries, "#EXT-X-ENDLIST" in text


def request_headers_for_item(item):
    headers = dict(item.get("headers") or {})
    if "watchtivo" in str(item.get("url", "")).lower():
        headers["Cache-Control"] = "no-cache, no-store, max-age=0"
        headers["Pragma"] = "no-cache"
    return headers


def get_playlist(item):
    data, final_url, _ = request_bytes(
        item["url"],
        request_headers_for_item(item)
    )
    text = data.decode("utf-8", errors="replace").lstrip("\ufeff")

    if "#EXT-X-STREAM-INF" in text:
        variants = []
        lines = text.splitlines()

        for i, line in enumerate(lines):
            if not line.strip().startswith("#EXT-X-STREAM-INF"):
                continue

            match = re.search(r"BANDWIDTH=(\d+)", line)
            bandwidth = int(match.group(1)) if match else 0

            for candidate in lines[i + 1:]:
                candidate = candidate.strip()
                if candidate and not candidate.startswith("#"):
                    variants.append((bandwidth, urljoin(final_url, candidate)))
                    break

        if not variants:
            raise RuntimeError("Master playlist boş.")

        media_url = max(variants, key=lambda x: x[0])[1]
        data, final_url, _ = request_bytes(
            media_url,
            request_headers_for_item(item),
            item["url"]
        )
        text = data.decode("utf-8", errors="replace")

    entries, endlist = parse_playlist(text, final_url)

    if not entries:
        raise RuntimeError("HLS playlist içinde segment bulunamadı.")

    return entries, final_url, endlist


def publish_manifest_locked():
    global ready

    if not segments:
        ready = False
        return

    items = list(segments)
    target = max(1, math.ceil(max(x["duration"] for x in items)))

    lines = [
        "#EXTM3U",
        "#EXT-X-VERSION:3",
        f"#EXT-X-TARGETDURATION:{target}",
        f"#EXT-X-MEDIA-SEQUENCE:{items[0]['local_sequence']}",
    ]

    for item in items:
        lines.append(f"#EXTINF:{item['duration']:.3f},")
        lines.append("/segments/" + item["filename"])

    if vod_complete:
        lines.append("#EXT-X-ENDLIST")

    with open(MANIFEST + ".tmp", "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
        f.flush()
        os.fsync(f.fileno())

    os.replace(MANIFEST + ".tmp", MANIFEST)
    ready = True


def add_segment(entry, token):
    global local_sequence, source_next_sequence

    with lock:
        if token != generation:
            return

        sequence = entry["source_sequence"]
        claimed_sequences.discard(sequence)
        pending_segments[sequence] = entry

        # İndirme sırası değişse bile oynatma sırası kaynak sırasıdır.
        while (
            source_next_sequence is not None
            and source_next_sequence in pending_segments
        ):
            ready_entry = pending_segments.pop(source_next_sequence)
            local_sequence += 1
            ready_entry["local_sequence"] = local_sequence
            segments.append(ready_entry)
            source_next_sequence += 1

        publish_manifest_locked()

    log(
        f"[TS HAZIR] {entry['filename']} "
        f"{entry['size'] / 1048576:.2f} MB"
    )


def download_segment(entry, playlist_url, item, token, number):
    # Her TS için yeniden kanalın orijinal adresine git.
    log("[SEGMENT ORIJINAL URL YENILEME] sıra=" + str(entry["sequence"]))
    fresh_entries, fresh_playlist_url, _ = get_playlist(item)

    if not is_current(token):
        return None

    fresh_entry = next(
        (x for x in fresh_entries if x["sequence"] == entry["sequence"]),
        None
    )
    if fresh_entry is None:
        raise RuntimeError(
            "Segment yeni playlist içinde bulunamadı: "
            + str(entry["sequence"])
        )

    entry = fresh_entry
    playlist_url = fresh_playlist_url

    data, final_url, content_type = request_bytes(
        entry["url"],
        request_headers_for_item(item),
        playlist_url
    )

    log(
        "[SEGMENT YONLENDIRME TAMAM] sıra="
        + str(entry["sequence"])
        + " hedef=" + urlsplit(final_url).netloc
        + " byte=" + str(len(data))
    )

    if not data or data[0] != 0x47:
        raise RuntimeError(
            "HLS segmenti MPEG-TS değil: " + content_type
        )

    if not is_current(token):
        return None

    filename = f"seg_{number:08d}.ts"
    final_path = os.path.join(SEG_DIR, filename)
    part_path = final_path + ".part"

    with open(part_path, "wb") as f:
        f.write(data)
        f.flush()
        os.fsync(f.fileno())

    if not is_current(token):
        try:
            os.remove(part_path)
        except FileNotFoundError:
            pass
        return None

    os.replace(part_path, final_path)

    return {
        "filename": filename,
        "duration": entry["duration"],
        "source_sequence": entry["sequence"],
        "size": len(data),
    }


def cleanup_played():
    # Yeni indirilen TS segmentleri sınırsız saklanır.
    # Yalnızca yeni içerik seçildiğinde clean_segments() eski
    # oynatma dosyalarını temizler.
    return

def downloader(token, item):
    global downloader_running, last_error, vod_complete, ready
    global source_next_sequence, segment_file_counter

    with lock:
        if token != generation:
            return
        downloader_running = True

    interval = 5
    max_segments_per_refresh = 3

    log("[HLS BAŞLADI] " + item["name"])
    log("[ORTAK HLS SİSTEMİ] TEK İŞÇİ / 5 SN / HER DÖNGÜDE ORİJİNAL URL")
    log("[ORTAK HLS SİSTEMİ] Her yenilemede en fazla 3 segment indirilecek.")
    log("[ORTAK HLS SİSTEMİ] HTTP yönlendirmeleri ve master playlist takip edilecek.")

    def wait_seconds(seconds):
        deadline = time.monotonic() + seconds
        while is_current(token):
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                return
            time.sleep(min(0.2, remaining))

    try:
        log("[İŞÇİ 1] BAŞLADI (5 sn aralık)")

        while is_current(token):
            cycle_started = time.monotonic()

            with lock:
                if token != generation or vod_complete:
                    break

            try:
                # Her döngüde mutlaka ilk/orijinal URL çağrılır.
                # request_bytes/urlopen HTTP Location yönlendirmelerini takip eder.
                entries, playlist_url, endlist = get_playlist(item)

                if not entries:
                    raise RuntimeError("Playlist içinde segment bulunamadı.")

                sequences = sorted(set(x["sequence"] for x in entries))

                if not sequences:
                    raise RuntimeError("Playlist sıra numarası boş.")

                with lock:
                    if token != generation:
                        break

                    # Canlı, film ve dizi HLS kaynaklarında ilk görülen
                    # segmentten başlayarak sıralı indirme yapılır.
                    if source_next_sequence is None:
                        source_next_sequence = min(sequences)
                        log(
                            "[HLS BAŞLANGIÇ SIRASI] "
                            + str(source_next_sequence)
                        )

                    # Canlı playlist eski segmentleri pencereden çıkardıysa
                    # mevcut en eski segmente ilerle.
                    if (
                        not endlist
                        and source_next_sequence < min(sequences)
                        and source_next_sequence not in claimed_sequences
                        and source_next_sequence not in pending_segments
                    ):
                        log(
                            "[HLS PENCERE İLERLEDİ] "
                            + str(source_next_sequence)
                            + " -> "
                            + str(min(sequences))
                        )
                        source_next_sequence = min(sequences)

                downloaded_count = 0

                # Aynı playlist yenilemesinde sıradaki en fazla 3 segment.
                while (
                    downloaded_count < max_segments_per_refresh
                    and is_current(token)
                ):
                    candidate = None
                    number = None

                    with lock:
                        if token != generation:
                            break

                        available = [
                            x for x in entries
                            if (
                                x["sequence"] >= source_next_sequence
                                and x["sequence"] not in claimed_sequences
                                and x["sequence"] not in pending_segments
                            )
                        ]

                        if available:
                            candidate = min(
                                available,
                                key=lambda x: x["sequence"]
                            )
                            claimed_sequences.add(candidate["sequence"])
                            segment_file_counter += 1
                            number = segment_file_counter

                        elif endlist:
                            all_done = (
                                source_next_sequence > max(sequences)
                                and not claimed_sequences
                                and not pending_segments
                            )

                            if all_done:
                                vod_complete = True
                                publish_manifest_locked()
                                log("[VOD TAMAMLANDI] " + item["name"])

                        if candidate is None:
                            break

                    log(
                        "[HLS SEGMENT] "
                        + str(candidate["sequence"])
                        + " / "
                        + str(downloaded_count + 1)
                        + ". segment / bu yenileme"
                    )

                    try:
                        result = download_segment(
                            candidate,
                            playlist_url,
                            item,
                            token,
                            number
                        )
                    except Exception:
                        with lock:
                            claimed_sequences.discard(candidate["sequence"])
                        raise

                    if result is None:
                        with lock:
                            claimed_sequences.discard(candidate["sequence"])
                        if not is_current(token):
                            break
                    else:
                        add_segment(result, token)
                        downloaded_count += 1

                        with lock:
                            if token == generation:
                                last_error = ""

                if not is_current(token):
                    break

                with lock:
                    if vod_complete:
                        break

                log(
                    "[HLS YENİLEME TAMAMLANDI] "
                    + str(downloaded_count)
                    + " segment indirildi; sonraki kontrol 5 saniyelik döngüde."
                )

            except Exception as exc:
                with lock:
                    if token == generation:
                        last_error = str(exc)

                log("[HLS HATA] " + str(exc))
                log("[HLS YENİDEN DENEME] 2 saniye sonra ilk/orijinal URL çağrılacak.")

                wait_seconds(2)
                continue

            remaining = interval - (time.monotonic() - cycle_started)
            if remaining > 0:
                wait_seconds(remaining)

    finally:
        cleanup_done = False

        # Kilit altında kontrol ve temizlik: yeni kanal seçimiyle yarışmayı önler.
        with lock:
            if token == generation:
                downloader_running = False

                clean_segments()
                segments.clear()
                claimed_sequences.clear()
                pending_segments.clear()
                ready = False
                vod_complete = False
                source_next_sequence = None
                segment_file_counter = 0

                cleanup_done = True

        if cleanup_done:
            log("[YAYIN DURDU] Eski TS segmentleri ve manifest temizlendi: " + item["name"])
        else:
            log("[ESKİ HLS İŞÇİSİ] Yeni kanalın segmentlerine dokunulmadı: " + item["name"])
def select_item(kind, index):
    global generation, active_item, active_kind, active_mode
    global local_sequence, played_sequence, ready
    global vod_complete, downloader_running, last_error
    global claimed_sequences, pending_segments
    global source_next_sequence, segment_file_counter

    if kind not in library:
        raise RuntimeError("Bilinmeyen liste.")

    if index < 0 or index >= len(library[kind]):
        raise RuntimeError("Geçersiz kayıt numarası.")

    item = library[kind][index]

    with lock:
        generation += 1
        token = generation

        active_item = item
        active_kind = kind
        active_mode = "checking"

        local_sequence = 0
        played_sequence = 0
        ready = False
        vod_complete = False
        downloader_running = False
        last_error = ""
        segments.clear()
        claimed_sequences.clear()
        pending_segments.clear()
        source_next_sequence = None
        segment_file_counter = 0

    clean_segments()
    log("[ESKİ TS SEGMENTLERİ TEMİZLENDİ]")
    log("[SEÇİLDİ] " + item["name"])

    mode = detect_mode(item)

    with lock:
        if token != generation:
            raise RuntimeError("Kanal seçimi değişti.")
        active_mode = mode

    log("[YAYIN TÜRÜ] " + mode.upper())

    if mode == "hls":
        threading.Thread(
            target=downloader,
            args=(token, item),
            daemon=True
        ).start()

    return {
        "ok": True,
        "name": item["name"],
        "kind": kind,
        "mode": mode,
    }



def select_external_item(data):
    global generation, active_item, active_kind, active_mode
    global local_sequence, played_sequence, ready
    global vod_complete, downloader_running, last_error
    global claimed_sequences, pending_segments
    global source_next_sequence, segment_file_counter

    url = str(data.get("url") or "").strip()
    if not url.startswith(("http://", "https://")):
        raise RuntimeError("Geçersiz WebApp yayın adresi.")

    headers = data.get("headers") or {}
    if isinstance(headers, str):
        try:
            headers = json.loads(headers)
        except Exception:
            headers = {}

    if not isinstance(headers, dict):
        headers = {}

    headers = {
        str(k): str(v)
        for k, v in headers.items()
        if str(k).lower() not in ("host", "content-length", "connection")
    }

    name = str(data.get("name") or "WebApp yayını").strip()
    kind = str(data.get("kind") or "live")
    if kind not in ("live", "movies", "series"):
        kind = "live"

    item = {
        "name": name or "WebApp yayını",
        "group": "WebApp",
        "logo": "",
        "url": url,
        "headers": headers,
        "kind": kind,
        "index": -1,
    }

    with lock:
        generation += 1
        token = generation
        active_item = item
        active_kind = kind
        active_mode = "checking"
        local_sequence = 0
        played_sequence = 0
        ready = False
        vod_complete = False
        downloader_running = False
        last_error = ""
        segments.clear()
        claimed_sequences.clear()
        pending_segments.clear()
        source_next_sequence = None
        segment_file_counter = 0

    clean_segments()
    log("[WEBAPP SEÇİMİ] " + item["name"])

    mode = detect_mode(item)

    with lock:
        if token != generation:
            raise RuntimeError("Yeni yayın seçildi.")
        active_mode = mode

    log("[WEBAPP YAYIN TÜRÜ] " + mode.upper())

    if mode == "hls":
        threading.Thread(
            target=downloader,
            args=(token, item),
            daemon=True
        ).start()

    return {
        "ok": True,
        "name": item["name"],
        "kind": kind,
        "mode": mode,
    }


HTML = r"""
<!doctype html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>İSA TV HD</title>
<style>
*{box-sizing:border-box}
body{margin:0;background:#080b12;color:#fff;font-family:Arial;height:100vh;overflow:hidden}
#app{display:flex;height:100vh}
#side{width:360px;min-width:260px;background:#111827;display:flex;flex-direction:column;border-right:1px solid #283044}
#brand{padding:16px;font-size:22px;font-weight:bold}
#tabs{display:flex;gap:5px;padding:0 9px 10px}
.tab{flex:1;padding:11px 5px;border:0;border-radius:7px;background:#29354a;color:white;font-weight:bold}
.tab.active{background:#d71920}
#search{margin:0 10px 10px;padding:11px;border:1px solid #39445a;border-radius:7px;background:#080b12;color:white}
#groups{display:flex;gap:5px;flex-wrap:wrap;max-height:110px;overflow:auto;padding:0 10px 10px}
.group{border:0;border-radius:6px;padding:7px 9px;background:#29354a;color:#ddd}
.group.active{background:#d71920}
#crumb{padding:8px 12px;color:#bbb;font-size:12px}
#count{padding:5px 12px;color:#9ca3af;font-size:12px}
#list{overflow:auto;flex:1}
.row{display:flex;align-items:center;gap:10px;padding:10px;border-bottom:1px solid #202b3b;cursor:pointer;min-height:55px}
.row.active{background:#263246;border-left:4px solid #e11d2e}
.row img{width:42px;height:42px;object-fit:contain;border-radius:5px;background:#080b12}
.name{font-size:14px;line-height:1.3}
.sub{font-size:11px;color:#9ca3af;margin-top:4px}
#main{flex:1;min-width:0;display:flex;flex-direction:column;align-items:center;justify-content:center;padding:16px}
#title{font-size:20px;font-weight:bold;margin-bottom:12px;text-align:center}
#videoWrap{width:100%;max-width:1150px;aspect-ratio:16/9;background:#000}
video{width:100%;height:100%;object-fit:contain;background:#000}
#status{width:100%;max-width:1150px;padding:12px 4px;text-align:center;color:#d1d5db;min-height:42px;font-size:14px}
#sound{background:#d71920;color:#fff;border:0;border-radius:8px;padding:12px 22px;font-weight:bold}
#back{display:none;background:#29354a;color:white;border:0;padding:8px;margin:5px;border-radius:5px}
@media(max-width:700px){
 #side{width:43%;min-width:140px}
 #brand{font-size:17px;padding:12px 7px}
 #tabs{padding:0 5px 7px;gap:3px}
 .tab{font-size:11px;padding:9px 2px}
 #search{width:calc(100% - 14px);margin:0 7px 7px;padding:8px}
 #groups{padding:0 6px 7px;gap:4px}
 .group{font-size:10px;padding:6px}
 .row{padding:7px 5px;gap:6px}
 .row img{width:30px;height:30px}
 .name{font-size:12px}
 #main{padding:7px}
 #title{font-size:15px}
 #status{font-size:12px}
}
#videoWrap,#sound{display:none!important}
</style>
</head>
<body>
<div id="app">
<aside id="side">
 <div id="brand">📺 İSA TV HD</div>
 <div id="tabs">
  <button class="tab active" data-kind="live">CANLI TV</button>
  <button class="tab" data-kind="movies">FİLMLER</button>
  <button class="tab" data-kind="series">DİZİLER</button>
 </div>
 <input id="search" placeholder="Ara...">
 <div id="groups"></div>
 <button id="back">← DİZİ LİSTESİNE DÖN</button>
 <div id="crumb"></div>
 <div id="count"></div>
 <div id="list"></div>
</aside>
<main id="main">
 <div id="title">Bir yayın seç</div>
 <div id="videoWrap"><video id="video" controls playsinline autoplay></video></div>
 <div id="status">Canlı TV, filmler veya diziler arasından seçim yap.</div>
 <button id="sound">🔊 SESİ AÇ</button>
</main>
</div>

<script src="https://cdn.jsdelivr.net/npm/hls.js@1.5.15/dist/hls.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/mpegts.js@1.8.0/dist/mpegts.min.js"></script>
<script>
const $=id=>document.getElementById(id);
const video=$("video");
let kind="live",items=[],group="Tümü",hls=null,ts=null;
let selected=-1,seriesTree=null,selectedSeries=null,selectedSeason=null;

function msg(t){$("status").textContent=t}

function destroy(){
 if(hls){try{hls.destroy()}catch(e){}hls=null}
 if(ts){try{ts.pause();ts.unload();ts.detachMediaElement();ts.destroy()}catch(e){}ts=null}
 video.pause();video.removeAttribute("src");video.load();video.muted=true;
}

async function api(url,body){
 const r=await fetch(url,body?{
  method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(body)
 }:{cache:"no-store"});
 const d=await r.json();
 if(!r.ok)throw Error(d.error||"Sunucu hatası");
 return d;
}

function startHls(){
 msg("İlk TS segmenti bekleniyor...");
 if(window.Hls&&Hls.isSupported()){
  hls=new Hls({enableWorker:true,lowLatencyMode:false,liveSyncDurationCount:1,liveMaxLatencyDurationCount:4,backBufferLength:0});
  hls.attachMedia(video);
  hls.on(Hls.Events.MEDIA_ATTACHED,async()=>{
   for(let i=0;i<240;i++){
    try{
     const s=await api("/status");
     if(s.ready){hls.loadSource("/live.m3u8");return}
     if(s.error)msg("Yayın bekleniyor: "+s.error);
    }catch(e){}
    await new Promise(r=>setTimeout(r,500));
   }
   msg("İlk TS segmenti hazır olmadı.");
  });
  hls.on(Hls.Events.MANIFEST_PARSED,()=>{
   msg("HLS hazır.");
   hls.startLoad(-1);
   video.play().catch(()=>msg("Oynatmak için ▶ tuşuna bas."));
  });
  hls.on(Hls.Events.ERROR,(e,d)=>{
   msg("HLS HATA: "+d.type+" / "+d.details);
   if(d.fatal){
    if(d.type===Hls.ErrorTypes.NETWORK_ERROR)hls.startLoad();
    else if(d.type===Hls.ErrorTypes.MEDIA_ERROR)hls.recoverMediaError();
   }
  });
 }else if(video.canPlayType("application/vnd.apple.mpegurl")){
  video.src="/live.m3u8";video.load();
 }else msg("Tarayıcı HLS desteklemiyor.");
}

function startTs(){
 if(!window.mpegts||!mpegts.isSupported()){
  msg("MPEG-TS oynatma desteği yok.");return;
 }
 msg("TS bağlantısı kuruluyor...");
 ts=mpegts.createPlayer({
  type:"mpegts",
  isLive:kind==="live",
  url:"/stream",
  hasAudio:true,
  hasVideo:true
 },{
  enableWorker:false,
  enableStashBuffer:true,
  stashInitialSize:384*1024,
  lazyLoad:false,
  liveBufferLatencyChasing:false,
  liveBufferLatencyMaxLatency:6,
  liveBufferLatencyMinRemain:1,
  fixAudioTimestampGap:true,
  autoCleanupSourceBuffer:true,
  autoCleanupMaxBackwardDuration:30,
  autoCleanupMinBackwardDuration:15
 });
 ts.attachMediaElement(video);
 ts.on(mpegts.Events.ERROR,(type,detail,info)=>{
  msg("TS HATA: "+type+" / "+detail);
 });
 ts.load();
 ts.play().then(()=>msg("TS yayını oynatılıyor.")).catch(()=>msg("TS hazır. ▶ tuşuna bas."));
}

function startMedia(){
 video.src="/stream?play="+Date.now();
 video.load();
 video.play().then(()=>msg("Video oynatılıyor.")).catch(()=>msg("Oynatmak için ▶ tuşuna bas."));
}

async function launchAndroidPlayer(path,mime){
  const target=new URL(path,location.origin);
  const intent=
    "intent://"+target.host+target.pathname+target.search+
    "#Intent;scheme="+target.protocol.replace(":","")+
    ";action=android.intent.action.VIEW"+
    ";type="+mime+";end";

  msg("Yayın Android video oynatıcısına gönderiliyor...");
  window.location.href=intent;
}

async function choose(index){
  const item=items[index];
  if(!item)return;

  selected=index;
  render();
  destroy();

  $("title").textContent=item.name;
  msg("Yayın hazırlanıyor...");

  try{
    const d=await api("/select",{kind,index});

    if(d.mode==="hls"){
      msg("İlk TS segmenti bekleniyor...");

      const deadline=Date.now()+180000;

      while(Date.now()<deadline){
        const state=await api("/status");

        if(state.channel!==item.name || state.mode!=="hls"){
          msg("Yayın seçimi değişti.");
          return;
        }

        if(state.ready && state.segments>0){
          msg("İlk TS hazır. 2 saniye bekleniyor...");
          await new Promise(resolve=>setTimeout(resolve,2000));

          const check=await api("/status");

          if(
            check.ready &&
            check.mode==="hls" &&
            check.channel===item.name &&
            check.segments>0
          ){
            await launchAndroidPlayer(
              "/live.m3u8",
              "application/vnd.apple.mpegurl"
            );
            return;
          }
        }

        await new Promise(resolve=>setTimeout(resolve,500));
      }

      msg("İlk TS hazır olmadı. Sunucu günlüğünü kontrol et.");
      return;
    }

    if(d.mode==="ts"){
      await launchAndroidPlayer("/stream","video/mp2t");
      return;
    }

    if(d.mode==="media"){
      await launchAndroidPlayer("/stream","video/*");
      return;
    }

    msg("Yayın türü desteklenmiyor.");
  }catch(e){
    msg("YAYIN HATASI: "+e.message);
  }
}
function row(item,index,subtitle){
 const el=document.createElement("div");
 el.className="row"+(selected===index?" active":"");
 if(item.logo){
  const im=document.createElement("img");
  im.src=item.logo;im.loading="lazy";im.onerror=()=>im.remove();
  el.appendChild(im);
 }
 const info=document.createElement("div");
 const n=document.createElement("div");n.className="name";n.textContent=item.name;
 const s=document.createElement("div");s.className="sub";s.textContent=subtitle||item.group||"";
 info.append(n,s);el.appendChild(info);
 el.onclick=()=>choose(index);
 return el;
}

function renderGroups(){
 const names=["Tümü",...new Set(items.map(x=>x.group||"Grupsuz"))];
 $("groups").innerHTML="";
 names.forEach(n=>{
  const b=document.createElement("button");
  b.className="group"+(group===n?" active":"");
  b.textContent=n;
  b.onclick=()=>{
    group=n;
    selectedSeries=null;
    selectedSeason=null;
    $("search").value="";
    renderGroups();
    render();
  };
  $("groups").appendChild(b);
 });
}

function seriesInfo(title){
  const raw=String(title||"").trim();
  const patterns=[
    /^(.*?)\s*[-_. ]*\bS(?:eason)?\s*0*(\d{1,2})\s*[-_. ]*\bE(?:pisode)?\s*0*(\d{1,3})\b/i,
    /^(.*?)\s*[-_. ]*\b(\d{1,2})\s*[xX]\s*0*(\d{1,3})\b/,
    /^(.*?)\s*[-_. ]*\b(\d{1,2})\s*[.]?\s*Sezon\s*[-_. ]*\b(\d{1,3})\s*[.]?\s*Bölüm\b/i,
    /^(.*?)\s*[-_. ]*\bSeason\s*0*(\d{1,2})\s*[-_. ]*\bEpisode\s*0*(\d{1,3})\b/i
  ];
  for(const re of patterns){
    const m=raw.match(re);
    if(m){
      const name=m[1].replace(/[\s._-]+$/,"").trim();
      if(name) return {
        series:name,
        season:Number(m[2]),
        episode:Number(m[3])
      };
    }
  }
  return {series:raw,season:1,episode:0};
}

function render(){
 const box=$("list");
 box.innerHTML="";
 const q=$("search").value.trim().toLocaleLowerCase("tr");

 $("back").style.display=selectedSeries?"block":"none";
 $("back").textContent=selectedSeason!==null
   ?"← SEZONLARA DÖN"
   :"← DİZİ LİSTESİNE DÖN";

 if(kind==="series"){
  $("groups").style.display=selectedSeries?"none":"flex";

  // Dizi seçildi: önce sezonları göster.
  if(selectedSeries && selectedSeason===null){
   $("crumb").textContent=selectedSeries.name+" / Sezonlar";

   const seasons=[...new Set(
     selectedSeries.episodes.map(x=>x.season)
   )].sort((a,b)=>a-b);

   const visible=seasons.filter(season=>
     ("sezon "+season).includes(q)
   );

   $("count").textContent=visible.length+" sezon";

   visible.forEach(season=>{
    const count=selectedSeries.episodes.filter(
      x=>x.season===season
    ).length;

    const el=document.createElement("div");
    el.className="row";
    const info=document.createElement("div");
    const n=document.createElement("div");
    n.className="name";
    n.textContent="Sezon "+season;
    const sub=document.createElement("div");
    sub.className="sub";
    sub.textContent=count+" bölüm";
    info.append(n,sub);
    el.appendChild(info);

    el.onclick=()=>{
      selectedSeason=season;
      $("search").value="";
      render();
    };
    box.appendChild(el);
   });
   return;
  }

  // Sezon seçildi: o sezonun bölümlerini sırala.
  if(selectedSeries && selectedSeason!==null){
   $("crumb").textContent=
     selectedSeries.name+" / Sezon "+selectedSeason;

   const eps=selectedSeries.episodes
     .filter(x=>x.season===selectedSeason)
     .filter(x=>x.item.name.toLocaleLowerCase("tr").includes(q))
     .sort((a,b)=>{
       if(a.episode!==b.episode) return a.episode-b.episode;
       return a.item.name.localeCompare(b.item.name,"tr");
     });

   $("count").textContent=eps.length+" bölüm";

   eps.forEach(x=>{
     const subtitle=x.episode>0
       ?"Bölüm "+x.episode
       :x.item.name;
     const actual_index = items.indexOf(x.item);
     if(actual_index >= 0) {
       box.appendChild(row(x.item,actual_index,subtitle));
     } else {
       console.warn("Dizi bölümü güncel listede bulunamadı:", x.item.name);
     }
   });
   return;
  }

  // Grup seçildi: gruptaki dizi adlarını listele.
  $("crumb").textContent="Dizi grupları";

  const map=new Map();
  items.forEach(item=>{
    const si=seriesInfo(item.name);
    const key=(item.group||"Grupsuz")+"||"+si.series;

    if(!map.has(key)){
      map.set(key,{
        name:si.series,
        group:item.group||"Grupsuz",
        episodes:[]
      });
    }

    map.get(key).episodes.push({
      item:item,
      season:si.season,
      episode:si.episode
    });
  });

  const all=[...map.values()]
    .filter(x=>
      (group==="Tümü"||x.group===group) &&
      (x.name+" "+x.group).toLocaleLowerCase("tr").includes(q)
    )
    .sort((a,b)=>a.name.localeCompare(b.name,"tr"));

  $("count").textContent=all.length+" dizi";

  all.slice(0,1500).forEach(series=>{
    series.episodes.sort((a,b)=>{
      if(a.season!==b.season) return a.season-b.season;
      return a.episode-b.episode;
    });

    const el=document.createElement("div");
    el.className="row";

    const info=document.createElement("div");
    const n=document.createElement("div");
    n.className="name";
    n.textContent=series.name;

    const sub=document.createElement("div");
    sub.className="sub";
    sub.textContent=series.group+" • "+series.episodes.length+" bölüm";

    info.append(n,sub);
    el.appendChild(info);

    el.onclick=()=>{
      selectedSeries=series;
      selectedSeason=null;
      $("search").value="";
      render();
    };

    box.appendChild(el);
  });
  return;
 }

 // Film ve canlı yayın listeleme davranışı korunur.
 $("groups").style.display="flex";
 $("crumb").textContent=kind==="live"?"Canlı yayınlar":"Film listesi";

 const filtered=items.filter(x=>
   (group==="Tümü"||x.group===group) &&
   (x.name+" "+x.group).toLocaleLowerCase("tr").includes(q)
 );

 $("count").textContent=filtered.length+" kayıt";
 filtered.slice(0,1500).forEach(x=>
   box.appendChild(row(x,x.index,x.group))
 );
}

async function loadKind(next){
 kind=next;group="Tümü";selected=-1;selectedSeries=null;selectedSeason=null;
 $("search").value="";
 document.querySelectorAll(".tab").forEach(b=>b.classList.toggle("active",b.dataset.kind===kind));
 destroy();
 $("title").textContent=kind==="live"?"Canlı TV":kind==="movies"?"Filmler":"Diziler";
 msg("Liste yükleniyor...");
 try{
  const d=await api("/api/library?kind="+kind);
  items=d.items;
  renderGroups();
  render();
  msg(items.length+" kayıt yüklendi.");
 }catch(e){msg("LİSTE HATASI: "+e.message)}
}

document.querySelectorAll(".tab").forEach(b=>b.onclick=()=>loadKind(b.dataset.kind));
$("search").addEventListener("input",render);
$("back").onclick=()=>{
 if(selectedSeason!==null){
   selectedSeason=null;
 }else{
   selectedSeries=null;
 }
 $("search").value="";
 render();
};
$("sound").onclick=()=>{video.muted=false;video.volume=1;video.play().catch(()=>{});$("sound").textContent="SES AÇIK"};
video.addEventListener("waiting",()=>msg("Yayın yükleniyor..."));
video.addEventListener("playing",()=>msg("Yayın oynatılıyor."));
video.addEventListener("error",()=>{if(video.error)msg("VIDEO HATA: "+video.error.code)});

loadKind("live");
</script>
</body>
</html>
"""


def is_ts_payload(data):
    # MPEG-TS paketleri 188 bayt aralıklarla 0x47 senkron baytı taşır.
    if len(data) < 377:
        return False
    limit = min(188, len(data) - 376)
    for offset in range(limit):
        if (
            data[offset] == 0x47
            and data[offset + 188] == 0x47
            and data[offset + 376] == 0x47
        ):
            return True
    return False


def read_first_stream_data(response, mode):
    data = bytearray()
    required = 377 if mode == "ts" else 1

    while len(data) < required:
        if hasattr(response, "read1"):
            chunk = response.read1(64 * 1024)
        else:
            chunk = response.read(64 * 1024)

        if not chunk:
            raise RuntimeError("Kaynak henüz geçerli veri göndermedi.")

        data.extend(chunk)

        if len(data) > 1024 * 1024:
            raise RuntimeError("İlk veri doğrulanamadı.")

    result = bytes(data)

    if mode == "ts" and not is_ts_payload(result):
        raise RuntimeError("İlk veri geçerli MPEG-TS değil.")

    return result


def open_original_stream(item, token, mode, extra_headers=None, timeout=90, retry_delay=1):
    # Her denemede mutlaka ilk/orijinal URL kullanılır.
    # urllib yönlendirmeleri Location başlıklarını otomatik takip eder.
    attempt = 0

    while is_current(token):
        response = None
        attempt += 1

        try:
            response = request_open(
                item["url"],
                item.get("headers"),
                extra_headers=extra_headers,
                timeout=timeout
            )

            first_data = read_first_stream_data(response, mode)

            try:
                host = urlsplit(response.geturl()).netloc
                log("[İLK VERİ ALINDI] " + item["name"] + " -> " + host)
            except Exception:
                pass

            return response, first_data

        except Exception as exc:
            if response is not None:
                try:
                    response.close()
                except Exception:
                    pass

            if not is_current(token):
                break

            log(
                "[İLK VERİ BEKLENİYOR] "
                + item["name"]
                + " / deneme "
                + str(attempt)
                + " / "
                + str(exc)
            )
            time.sleep(retry_delay)

    raise RuntimeError("İçerik değişti veya bağlantı iptal edildi.")



class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.0"

    def send_bytes(self, code, data, content_type):
        self.send_response(code)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("Connection", "close")
        self.end_headers()
        try:
            self.wfile.write(data)
        except (BrokenPipeError, ConnectionResetError):
            pass

    def send_json(self, code, data):
        self.send_bytes(
            code,
            json.dumps(data, ensure_ascii=False).encode("utf-8"),
            "application/json; charset=utf-8"
        )

    def do_GET(self):
        path = self.path.split("?", 1)[0]

        if path == "/":
            self.send_bytes(200, HTML.encode(), "text/html; charset=utf-8")
            return

        if path == "/api/library":
            from urllib.parse import parse_qs
            query = parse_qs(urlsplit(self.path).query)
            kind = query.get("kind", ["live"])[0]

            if kind not in library:
                self.send_json(400, {"error": "Geçersiz liste"})
                return

            items = [
                {
                    "index": x["index"],
                    "name": x["name"],
                    "group": x["group"],
                    "logo": x["logo"],
                }
                for x in library[kind]
            ]
            self.send_json(200, {"kind": kind, "count": len(items), "items": items})
            return

        if path == "/status":
            with lock:
                state = {
                    "ready": ready,
                    "mode": active_mode,
                    "kind": active_kind,
                    "channel": active_item["name"] if active_item else "",
                    "downloading": downloader_running,
                    "segments": len(segments),
                    "vod_complete": vod_complete,
                    "error": last_error,
                }
            self.send_json(200, state)
            return

        if path == "/live.m3u8":
            with lock:
                available = active_mode == "hls" and ready and os.path.isfile(MANIFEST)
                data = open(MANIFEST, "rb").read() if available else b"#EXTM3U\n"

            self.send_bytes(
                200 if available else 503,
                data,
                "application/vnd.apple.mpegurl"
            )
            return

        if path.startswith("/segments/"):
            name = unquote(path[len("/segments/"):])
            if not re.fullmatch(r"seg_\d{8}\.ts", name):
                self.send_error(400)
                return

            target = os.path.join(SEG_DIR, name)
            try:
                size = os.path.getsize(target)
                self.send_response(200)
                self.send_header("Content-Type", "video/mp2t")
                self.send_header("Content-Length", str(size))
                self.send_header("Cache-Control", "no-store")
                self.send_header("Connection", "close")
                self.end_headers()
                with open(target, "rb") as f:
                    shutil.copyfileobj(f, self.wfile, 256 * 1024)
            except FileNotFoundError:
                self.send_error(404)
            except (BrokenPipeError, ConnectionResetError):
                pass
            return


        if path == "/stream":
            with lock:
                item = active_item
                token = generation
                mode = active_mode

            if not item or mode not in ("ts", "media"):
                self.send_error(409, "Aktif TS veya medya kaynağı yok.")
                return

            incoming_range = self.headers.get("Range")
            initial_headers = {}
            if incoming_range:
                initial_headers["Range"] = incoming_range

            upstream = None
            headers_sent = False
            sent = 0
            expected_length = None
            accept_ranges = False
            initial_offset = 0

            watchtivo = "watchtivo" in str(item.get("url", "")).lower()
            watchtivo_part_bytes = 0
            watchtivo_part_number = 0
            watchtivo_total_bytes = 0

            if incoming_range:
                match = re.match(r"bytes=(\d+)-", incoming_range.strip(), re.I)
                if match:
                    initial_offset = int(match.group(1))

            try:
                upstream, first_data = open_original_stream(
                    item,
                    token,
                    mode,
                    extra_headers=initial_headers,
                    timeout=90,
                    retry_delay=4 if watchtivo else 1
                )

                status = upstream.getcode()
                content_type = upstream.headers.get("Content-Type", "")

                if mode == "ts" and (
                    not content_type
                    or "octet-stream" in content_type.lower()
                ):
                    content_type = "video/mp2t"

                length_header = upstream.headers.get("Content-Length", "")
                if length_header.isdigit():
                    expected_length = int(length_header)

                content_range = upstream.headers.get("Content-Range", "")
                range_match = re.match(
                    r"bytes\s+(\d+)-(\d+)/(\d+|\*)",
                    content_range.strip(),
                    re.I
                )

                if range_match:
                    initial_offset = int(range_match.group(1))
                    range_end = int(range_match.group(2))
                    if expected_length is None:
                        expected_length = range_end - initial_offset + 1

                raw_accept_ranges = upstream.headers.get(
                    "Accept-Ranges", ""
                ).strip().lower()

                accept_ranges = (
                    raw_accept_ranges == "bytes"
                    or bool(re.fullmatch(r"0-\d+", raw_accept_ranges))
                    or (status == 206 and bool(range_match))
                )

                # İlk veri, yanıt başlıkları gönderilmeden önce doğrulanır.
                if expected_length is not None:
                    first_data = first_data[:expected_length]

                self.send_response(status)
                self.send_header(
                    "Content-Type",
                    content_type or "application/octet-stream"
                )

                sent_length = upstream.headers.get("Content-Length")
                if sent_length:
                    self.send_header("Content-Length", sent_length)
                elif status == 206 and range_match:
                    self.send_header(
                        "Content-Length",
                        str(int(range_match.group(2)) -
                            int(range_match.group(1)) + 1)
                    )

                if content_range:
                    self.send_header("Content-Range", content_range)

                if accept_ranges:
                    self.send_header("Accept-Ranges", "bytes")

                self.send_header("Cache-Control", "no-store, no-cache")
                self.send_header("Access-Control-Allow-Origin", "*")
                self.send_header("Connection", "close")
                self.end_headers()

                headers_sent = True
                self.close_connection = True

                if first_data:
                    self.wfile.write(first_data)
                    self.wfile.flush()
                    sent += len(first_data)

                    if watchtivo:
                        watchtivo_part_bytes += len(first_data)
                        watchtivo_total_bytes += len(first_data)

                log(
                    "[STREAM BAŞLADI] "
                    + item["name"]
                    + " / tür=" + mode
                    + " / HTTP=" + str(status)
                    + " / Range=" + (incoming_range or "yok")
                    + " / uzunluk=" + str(expected_length)
                )

                while is_current(token):
                    remaining = (
                        expected_length - sent
                        if expected_length is not None
                        else None
                    )

                    if remaining is not None and remaining <= 0:
                        log("[STREAM ARALIĞI TAMAMLANDI] " + item["name"])
                        break

                    read_size = 64 * 1024
                    if remaining is not None:
                        read_size = max(1, min(read_size, remaining))

                    try:
                        if hasattr(upstream, "read1"):
                            chunk = upstream.read1(read_size)
                        else:
                            chunk = upstream.read(read_size)
                    except http.client.IncompleteRead as exc:
                        chunk = exc.partial or b""
                    except Exception as exc:
                        log("[STREAM OKUMA KESİLDİ] " + str(exc))
                        chunk = b""

                    if chunk:
                        if remaining is not None:
                            chunk = chunk[:remaining]

                        self.wfile.write(chunk)
                        self.wfile.flush()
                        sent += len(chunk)

                        if watchtivo:
                            watchtivo_part_bytes += len(chunk)
                            watchtivo_total_bytes += len(chunk)

                            while watchtivo_part_bytes >= 1024 * 1024:
                                watchtivo_part_number += 1
                                log(
                                    f"[WATCHTIVO PARÇA {watchtivo_part_number:06d}] "
                                    f"1 MB / toplam "
                                    f"{watchtivo_total_bytes / 1048576:.2f} MB"
                                )
                                watchtivo_part_bytes -= 1024 * 1024

                        continue

                    # TS canlı yayınları eski davranış gibi yeniden bağlanır.
                    reconnect = mode == "ts"
                    retry_headers = {}

                    # Film/dizi: yalnızca beklenen yanıt gövdesi eksikse
                    # ve kaynak Range destekliyorsa aynı yanıt tamamlanır.
                    if (
                        mode == "media"
                        and expected_length is not None
                        and sent < expected_length
                        and accept_ranges
                    ):
                        retry_offset = initial_offset + sent
                        retry_headers["Range"] = (
                            "bytes=" + str(retry_offset) + "-"
                        )
                        reconnect = True

                    if not reconnect or not is_current(token):
                        if mode == "media" and expected_length is not None:
                            log(
                                "[MEDYA AKTARIMI BİTTİ] "
                                + item["name"]
                                + " / gönderilen="
                                + str(sent)
                                + " / beklenen="
                                + str(expected_length)
                            )
                        break

                    try:
                        upstream.close()
                    except Exception:
                        pass

                    if watchtivo:
                        log("[WATCHTIVO] Bağlantı kesildi; 4 saniye bekleniyor.")
                        deadline = time.monotonic() + 4
                        while is_current(token) and time.monotonic() < deadline:
                            time.sleep(
                                min(0.2, max(0, deadline - time.monotonic()))
                            )
                        if not is_current(token):
                            break
                    else:
                        log(
                            "[YENİDEN BAĞLANILIYOR] "
                            + item["name"]
                            + " / gönderilen="
                            + str(sent)
                        )

                    upstream, retry_first_data = open_original_stream(
                        item,
                        token,
                        mode,
                        extra_headers=retry_headers,
                        timeout=90,
                        retry_delay=4 if watchtivo else 1
                    )

                    if mode == "media":
                        retry_status = upstream.getcode()
                        retry_range = upstream.headers.get("Content-Range", "")
                        retry_match = re.match(
                            r"bytes\s+(\d+)-(\d+)/(\d+|\*)",
                            retry_range.strip(),
                            re.I
                        )
                        required_offset = initial_offset + sent

                        # Kaynak Range isteğini yok sayıp dosyanın başını
                        # döndürürse aynı dosyanın başını ikinci kez ekleme.
                        if (
                            retry_status != 206
                            or not retry_match
                            or int(retry_match.group(1)) != required_offset
                        ):
                            log(
                                "[RANGE DEVAMI REDDEDİLDİ] "
                                + item["name"]
                                + " / HTTP=" + str(retry_status)
                                + " / beklenen byte=" + str(required_offset)
                                + " / Content-Range=" + retry_range
                            )
                            break

                        remaining = expected_length - sent
                        retry_first_data = retry_first_data[:remaining]

                    if retry_first_data:
                        self.wfile.write(retry_first_data)
                        self.wfile.flush()
                        sent += len(retry_first_data)

                        if watchtivo:
                            watchtivo_part_bytes += len(retry_first_data)
                            watchtivo_total_bytes += len(retry_first_data)

                    if mode == "media":
                        log(
                            "[MEDYA BYTE DEVAMI] "
                            + item["name"]
                            + " / toplam gönderilen="
                            + str(sent)
                        )

            except (BrokenPipeError, ConnectionResetError):
                log(
                    "[STREAM İSTEMCİ KAPATTI] "
                    + item["name"]
                    + " / gönderilen="
                    + str(sent)
                )
            except Exception as exc:
                log("[STREAM HATA] " + item["name"] + " / " + str(exc))
                if not headers_sent:
                    try:
                        self.send_error(
                            502,
                            "Kaynak yayın bağlantısı kurulamadı."
                        )
                    except Exception:
                        pass
            finally:
                if upstream is not None:
                    try:
                        upstream.close()
                    except Exception:
                        pass
            return

    def do_POST(self):
        path = self.path.split("?", 1)[0]
        try:
            length = int(self.headers.get("Content-Length", "0"))
            body = self.rfile.read(min(length, 65536)) if length else b"{}"
            data = json.loads(body.decode("utf-8"))
        except Exception:
            data = {}

        if path == "/select-url":
            try:
                result = select_external_item(data)
                self.send_json(200, result)
            except Exception as exc:
                log("[WEBAPP SEÇİM HATASI] " + str(exc))
                self.send_json(400, {"ok": False, "error": str(exc)})
            return

        if path == "/select":
            try:
                result = select_item(
                    str(data.get("kind", "live")),
                    int(data.get("index", -1))
                )
                self.send_json(200, result)
            except Exception as exc:
                log("[SEÇİM HATASI] " + str(exc))
                self.send_json(400, {"ok": False, "error": str(exc)})
            return

        if path == "/played":
            global played_sequence
            try:
                value = int(data.get("sequence", 0))
                with lock:
                    played_sequence = max(played_sequence, value)
                cleanup_played()
            except Exception:
                pass
            self.send_json(200, {"ok": True})
            return

        self.send_error(404)

    def log_message(self, fmt, *args):
        log("[HTTP] " + (fmt % args))


def main():
    load_library()
    clean_segments()

    log("CANLI TV: " + str(len(library["live"])))
    log("FİLMLER: " + str(len(library["movies"])))
    log("DİZİ BÖLÜMLERİ: " + str(len(library["series"])))
    log("VLC başlıkları etkin: User-Agent / Origin / Referer / Cookie")
    log("TS doğrudan aktarım etkin.")
    log("HLS canlı ve VOD desteği etkin.")
    log("Adres: http://127.0.0.1:" + str(PORT))

    server = ThreadingHTTPServer(("0.0.0.0", PORT), Handler)
    server.daemon_threads = True
    server.serve_forever()


if __name__ == "__main__":
    main()
