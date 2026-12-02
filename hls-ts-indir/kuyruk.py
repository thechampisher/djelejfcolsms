import os
import re
import time
import threading
import urllib.request
import urllib.parse
import queue
import signal
import sys

SOURCE = "http://line.watchtivo-8k.com/play/live.php?mac=00:1A:79:A8:B7:16&stream=988854&extension=m3u8"

BASE = os.path.expanduser("~/hls-ts-indir")
SEGDIR = os.path.join(BASE, "segments")
OUTPUT = os.path.join(BASE, "yayin.ts")

os.makedirs(SEGDIR, exist_ok=True)

jobs = queue.Queue()
known = set()
completed = set()
lock = threading.Lock()
stop_event = threading.Event()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Accept": "*/*",
    "Connection": "keep-alive"
}

def log(message):
    print(time.strftime("[%H:%M:%S]"), message, flush=True)

def request(url):
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=20) as response:
        return response.read()

def get_playlist(url):
    data = request(url).decode("utf-8", errors="replace")

    # Master playlist ise ilk varyantı seç.
    if "#EXT-X-STREAM-INF" in data:
        lines = data.splitlines()
        for i, line in enumerate(lines):
            if line.startswith("#EXT-X-STREAM-INF"):
                for variant in lines[i + 1:]:
                    variant = variant.strip()
                    if variant and not variant.startswith("#"):
                        return get_playlist(
                            urllib.parse.urljoin(url, variant)
                        )
        raise Exception("Alt yayın listesi bulunamadı")

    if "#EXT-X-KEY" in data and not re.search(
        r'#EXT-X-KEY:.*METHOD=NONE', data
    ):
        raise Exception("Şifreli HLS tespit edildi; desteklenmiyor")

    if "#EXT-X-BYTERANGE" in data:
        raise Exception("BYTERANGE segmentleri desteklenmiyor")

    match = re.search(r"#EXT-X-MEDIA-SEQUENCE:(\d+)", data)
    sequence = int(match.group(1)) if match else 0

    segments = []
    duration = 0

    for line in data.splitlines():
        line = line.strip()

        if line.startswith("#EXTINF:"):
            try:
                duration = float(line.split(":", 1)[1].split(",", 1)[0])
            except Exception:
                duration = 0

        elif line and not line.startswith("#"):
            segments.append((sequence, urllib.parse.urljoin(url, line), duration))
            sequence += 1
            duration = 0

    return segments

def playlist_worker():
    playlist_url = SOURCE

    while not stop_event.is_set():
        try:
            result = get_playlist(playlist_url)

            # Master playlist çözülmüşse doğrudan medya listesi URL'sini
            # yeniden bulmak için kaynak adresini kullanmaya devam ederiz.
            if isinstance(result, list):
                for seq, url, duration in result:
                    key = (seq, url)

                    with lock:
                        if key in known or key in completed:
                            continue
                        known.add(key)

                    jobs.put((seq, url, duration))
                    log(f"KUYRUĞA EKLENDİ | sıra={seq} | {url}")

        except Exception as error:
            log(f"PLAYLIST HATASI | {error} | 2 saniye sonra tekrar denenecek")

        stop_event.wait(2)

def segment_worker():
    with open(OUTPUT, "ab", buffering=0) as output:
        while not stop_event.is_set():
            try:
                seq, url, duration = jobs.get(timeout=1)
            except queue.Empty:
                continue

            filename = os.path.join(SEGDIR, f"segment_{seq:09d}.ts")
            temp = filename + ".part"

            while not stop_event.is_set():
                try:
                    log(f"İNDİRİLİYOR | sıra={seq}")

                    data = request(url)

                    if not data:
                        raise Exception("Boş segment")

                    with open(temp, "wb") as f:
                        f.write(data)

                    os.replace(temp, filename)

                    with open(filename, "rb") as f:
                        while True:
                            block = f.read(1024 * 1024)
                            if not block:
                                break
                            output.write(block)

                    with lock:
                        completed.add((seq, url))

                    log(
                        f"BAŞARILI | sıra={seq} | "
                        f"{len(data) / 1024:.1f} KB | "
                        f"kuyruk={jobs.qsize()}"
                    )

                    jobs.task_done()
                    break

                except Exception as error:
                    try:
                        if os.path.exists(temp):
                            os.remove(temp)
                    except OSError:
                        pass

                    log(
                        f"İSTEK BAŞARISIZ | sıra={seq} | {error} | "
                        "2 saniye sonra aynı segment tekrar istenecek"
                    )
                    stop_event.wait(2)

def shutdown(signum=None, frame=None):
    log("Durdurma isteği alındı. Mevcut indirme durduruluyor...")
    stop_event.set()

signal.signal(signal.SIGINT, shutdown)
signal.signal(signal.SIGTERM, shutdown)

log("HLS SEGMENT KUYRUĞU BAŞLATILDI")
log("Çıktı: " + OUTPUT)
log("Segment klasörü: " + SEGDIR)
log("Başarısız istekler 2 saniye sonra tekrar denenecek.")

producer = threading.Thread(target=playlist_worker, daemon=True)
consumer = threading.Thread(target=segment_worker, daemon=True)

producer.start()
consumer.start()

try:
    while not stop_event.is_set():
        time.sleep(1)
except KeyboardInterrupt:
    shutdown()

producer.join(timeout=3)
consumer.join(timeout=3)

log("İndirme durduruldu.")
log("Birleştirilmiş TS: " + OUTPUT)
