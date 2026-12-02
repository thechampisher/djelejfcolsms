import os
import re
import glob
import json
import time
import signal
import shutil
import socket
import threading
import subprocess
import mimetypes
from urllib.parse import urlsplit, unquote
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BASE = os.path.dirname(os.path.abspath(__file__))
RUNS = os.path.join(BASE, "runs")
OUT = os.path.join(BASE, "mp4_hls_80")
LOG = os.path.join(BASE, "segment_mp4_80.log")
SOURCE = None
PROCESS = None
ERROR = None
LOCK = threading.Lock()

def say(msg):
    print(msg, flush=True)

def stop_old_conversion():
    old_python = []
    old_ffmpeg = []

    for item in os.listdir("/proc"):
        if not item.isdigit():
            continue

        pid = int(item)
        if pid == os.getpid():
            continue

        try:
            with open(f"/proc/{pid}/cmdline", "rb") as f:
                args = f.read().split(b"\0")
            args = [x.decode(errors="ignore") for x in args if x]

            if not args:
                continue

            if os.path.basename(args[0]) == "ffmpeg":
                if (
                    SOURCE
                    and SOURCE in args
                    and os.path.join(BASE, "yayin_80.tmp.mp4") in args
                ):
                    old_ffmpeg.append(pid)

            if any(os.path.basename(x) == "mp4_80.py" for x in args):
                old_python.append(pid)

        except (OSError, PermissionError):
            pass

    for pid in old_ffmpeg + old_python:
        try:
            os.kill(pid, signal.SIGTERM)
            say(f"Önceki MP4 işlemi durduruldu: {pid}")
        except ProcessLookupError:
            pass

def find_source():
    import urllib.request
    import json

    source = "http://127.0.0.1:8090/live.m3u8"
    start_url = "http://127.0.0.1:8090/start"
    status_url = "http://127.0.0.1:8090/status"

    request = urllib.request.Request(
        start_url,
        data=b"",
        method="POST"
    )

    with urllib.request.urlopen(request, timeout=10) as response:
        response.read()

    say("TS indirme başlatıldı. İlk segment bekleniyor...")

    deadline = time.time() + 120
    last_error = ""

    while time.time() < deadline:
        try:
            with urllib.request.urlopen(status_url, timeout=5) as response:
                state = json.loads(response.read().decode("utf-8"))

            if state.get("ready") and state.get("segments", 0) > 0:
                say("İlk TS segmenti hazır.")
                return source

            if state.get("error"):
                last_error = state["error"]

        except Exception as exc:
            last_error = str(exc)

        time.sleep(1)

    raise RuntimeError(
        "İlk TS segmenti 120 saniyede alınamadı: " + last_error
    )

def choose_port():
    for port in (8090, 8091, 8092):
        s = socket.socket()
        try:
            s.bind(("127.0.0.1", port))
            return port
        except OSError:
            pass
        finally:
            s.close()
    raise RuntimeError("8090, 8091 ve 8092 portları dolu.")

def transcode():
    global PROCESS, ERROR

    cmd = [
        "ffmpeg",
        "-hide_banner",
        "-nostdin",
        "-y",
        "-loglevel", "warning",
        "-live_start_index", "0",
        "-i", SOURCE,
        "-map", "0:v:0",
        "-map", "0:a:0?",
        "-vf", "fps=80",
        "-fps_mode", "cfr",
        "-c:v", "libx264",
        "-preset", "ultrafast",
        "-tune", "zerolatency",
        "-crf", "25",
        "-pix_fmt", "yuv420p",
        "-g", "320",
        "-keyint_min", "320",
        "-sc_threshold", "0",
        "-c:a", "aac",
        "-b:a", "128k",
        "-ar", "48000",
        "-f", "hls",
        "-hls_time", "4",
        "-hls_list_size", "0",
        "-hls_playlist_type", "event",
        "-hls_segment_type", "fmp4",
        "-hls_fmp4_init_filename", "init.mp4",
        "-hls_flags", "independent_segments+temp_file",
        "-hls_segment_filename", os.path.join(OUT, "seg_%06d.m4s"),
        os.path.join(OUT, "stream.m3u8")
    ]

    say("80 FPS segment dönüştürme başladı.")
    say("Kaynak: " + SOURCE)

    try:
        with open(LOG, "w", buffering=1) as log:
            PROCESS = subprocess.Popen(
                cmd,
                stdin=subprocess.DEVNULL,
                stdout=log,
                stderr=subprocess.STDOUT,
                cwd=BASE
            )
            code = PROCESS.wait()

        if code != 0:
            ERROR = f"FFmpeg hata kodu: {code}"
            say(ERROR)
        else:
            say("FFmpeg işlemi sona erdi.")

    except Exception as e:
        ERROR = str(e)
        say("Dönüştürme hatası: " + ERROR)

PAGE = """<!doctype html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>80 FPS MP4 Yayın</title>
<style>
*{box-sizing:border-box}
html,body{margin:0;width:100%;height:100%;background:#000;color:#fff;font-family:Arial}
main{height:100%;display:flex;flex-direction:column;justify-content:center;align-items:center}
video{width:100%;max-height:88vh;background:#000}
button{padding:13px 28px;margin:12px;border:0;border-radius:7px;font-size:17px}
#status{font-size:13px;padding:8px;color:#ccc}
</style>
</head>
<body>
<main>
<video id="v" controls playsinline autoplay muted></video>
<button onclick="v.muted=false;v.play()">SESİ AÇ</button>
<div id="status">Yayın bekleniyor...</div>
</main>
<script src="https://cdn.jsdelivr.net/npm/hls.js@1"></script>
<script>
const v=document.getElementById('v');
const status=document.getElementById('status');
let hls=null;
let started=false;

function start(){
  if(started)return;
  if(window.Hls && Hls.isSupported()){
    hls=new Hls({
      enableWorker:true,
      lowLatencyMode:false,
      backBufferLength:30,
      maxBufferLength:30,
      liveSyncDurationCount:2
    });
    hls.loadSource('/stream.m3u8');
    hls.attachMedia(v);

    hls.on(Hls.Events.MANIFEST_PARSED,()=>{
      started=true;
      status.textContent='Segmentler oynatılıyor.';
      v.play().catch(()=>{});
    });

    hls.on(Hls.Events.ERROR,(event,data)=>{
      if(data.fatal){
        status.textContent='Yayın bağlantısı yeniden deneniyor...';
        hls.startLoad();
      }
    });
  }else if(v.canPlayType('application/vnd.apple.mpegurl')){
    v.src='/stream.m3u8';
    v.play().catch(()=>{});
  }
}

async function check(){
  try{
    const r=await fetch('/status',{cache:'no-store'});
    const s=await r.json();
    if(s.segments>0){
      status.textContent='Hazır: '+s.segments+' segment';
      start();
    }else if(s.error){
      status.textContent=s.error;
    }else{
      status.textContent='İlk segment bekleniyor...';
    }
  }catch(e){}
}
setInterval(check,1500);
check();
</script>
</body>
</html>
""".encode("utf-8")

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        path = unquote(urlsplit(self.path).path)

        if path == "/":
            data = PAGE
            content_type = "text/html; charset=utf-8"

        elif path == "/status":
            segments = glob.glob(os.path.join(OUT, "*.m4s"))
            payload = {
                "segments": len(segments),
                "playlist": os.path.isfile(os.path.join(OUT, "stream.m3u8")),
                "error": ERROR
            }
            data = json.dumps(payload).encode()
            content_type = "application/json"

        else:
            name = path.lstrip("/")
            target = os.path.realpath(os.path.join(OUT, name))
            root = os.path.realpath(OUT)

            if not target.startswith(root + os.sep) or not os.path.isfile(target):
                self.send_error(404)
                return

            size = os.path.getsize(target)
            start, end = 0, size - 1
            partial = False
            header = self.headers.get("Range")

            if header and header.startswith("bytes="):
                try:
                    left, right = header[6:].split("-", 1)
                    if left:
                        start = int(left)
                        end = int(right) if right else size - 1
                    else:
                        start = max(0, size - int(right))

                    if start >= size or start < 0 or end < start:
                        self.send_error(416)
                        return

                    end = min(end, size - 1)
                    partial = True
                except ValueError:
                    self.send_error(416)
                    return

            length = end - start + 1
            content_type = (
                "application/vnd.apple.mpegurl" if target.endswith(".m3u8")
                else "video/mp4" if target.endswith(".mp4")
                else "video/iso.segment" if target.endswith(".m4s")
                else "application/octet-stream"
            )

            self.send_response(206 if partial else 200)
            self.send_header("Content-Type", content_type)
            self.send_header("Accept-Ranges", "bytes")
            self.send_header("Cache-Control", "no-store")
            self.send_header("Content-Length", str(length))

            if partial:
                self.send_header("Content-Range", f"bytes {start}-{end}/{size}")

            self.end_headers()

            with open(target, "rb") as f:
                f.seek(start)
                remaining = length
                while remaining:
                    chunk = f.read(min(256 * 1024, remaining))
                    if not chunk:
                        break
                    self.wfile.write(chunk)
                    remaining -= len(chunk)
            return

        self.send_response(200)
        self.send_header("Content-Type", content_type)
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def log_message(self, fmt, *args):
        pass

def main():
    global SOURCE

    if subprocess.run(
        ["bash", "-lc", "command -v ffmpeg >/dev/null 2>&1"]
    ).returncode:
        raise RuntimeError("FFmpeg bulunamadı.")

    SOURCE = find_source()
    say("Aktif yayın listesi: " + SOURCE)

    stop_old_conversion()
    time.sleep(1)

    if os.path.isdir(OUT):
        shutil.rmtree(OUT)
    os.makedirs(OUT, exist_ok=True)

    port = choose_port()

    threading.Thread(target=transcode, daemon=True).start()

    server = ThreadingHTTPServer(("127.0.0.1", port), Handler)
    say("")
    say("OYNATICI SUNUCUSU AÇILDI")
    say(f"http://127.0.0.1:{port}/")
    say("Çıktı klasörü: " + OUT)
    say("Segmentler geldikçe oynatılacak.")
    server.serve_forever()

if __name__ == "__main__":
    main()
