import os
import glob
import socket
import subprocess
import threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BASE = os.path.dirname(os.path.abspath(__file__))
SOURCE = os.path.join(BASE, "yayin.ts")
OUTPUT = os.path.join(BASE, "yayin.mp4")
TEMP = os.path.join(BASE, "yayin_80.tmp.mp4")
SEGMENTS = os.path.join(BASE, "segments")
LOG = os.path.join(BASE, "mp4_80.log")
HOST = "127.0.0.1"
PORT = 8090

def log(message):
    print(message, flush=True)

def check_port():
    s = socket.socket()
    try:
        s.bind((HOST, PORT))
        return True
    except OSError:
        return False
    finally:
        s.close()

def cleanup_old_segments():
    count = 0
    for pattern in ("ffmpeg_*.ts", "*.part"):
        for path in glob.glob(os.path.join(SEGMENTS, pattern)):
            try:
                os.remove(path)
                count += 1
            except OSError as e:
                log("Segment silinemedi: " + str(e))
    log(f"Eski FFmpeg segmentleri temizlendi: {count}")

def convert():
    if not os.path.isfile(SOURCE):
        raise RuntimeError("yayin.ts bulunamadı.")

    if os.path.getsize(SOURCE) < 1024:
        raise RuntimeError("yayin.ts dosyası çok küçük veya boş.")

    if subprocess.run(
        ["bash", "-lc", "command -v ffmpeg >/dev/null 2>&1"]
    ).returncode:
        raise RuntimeError("FFmpeg bulunamadı.")

    cleanup_old_segments()

    if os.path.exists(TEMP):
        os.remove(TEMP)

    cmd = [
        "ffmpeg",
        "-hide_banner",
        "-y",
        "-i", SOURCE,
        "-map", "0:v:0",
        "-map", "0:a?",
        "-vf", "fps=80",
        "-fps_mode", "cfr",
        "-c:v", "libx264",
        "-preset", "veryfast",
        "-crf", "23",
        "-pix_fmt", "yuv420p",
        "-c:a", "aac",
        "-b:a", "128k",
        "-movflags", "+faststart",
        TEMP
    ]

    log("80 FPS MP4 dönüşümü başladı.")
    log("Kaynak: " + SOURCE)

    result = subprocess.run(cmd)

    if result.returncode != 0:
        raise RuntimeError("FFmpeg dönüşümü başarısız oldu.")

    if not os.path.isfile(TEMP) or os.path.getsize(TEMP) < 1024:
        raise RuntimeError("Oluşturulan MP4 geçersiz.")

    os.replace(TEMP, OUTPUT)
    log("MP4 başarıyla oluşturuldu.")
    log("Boyut: " + str(os.path.getsize(OUTPUT)) + " bayt")

PAGE = """<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>İSA TV MP4</title>
<style>
*{box-sizing:border-box}
body{margin:0;background:#000;color:#fff;font-family:Arial}
main{width:100%;height:100vh;display:flex;flex-direction:column;
justify-content:center;align-items:center}
video{width:100%;max-height:85vh;background:#000}
button{margin:15px;padding:13px 28px;border:0;border-radius:7px;
background:#fff;color:#000;font-size:17px}
</style>
</head>
<body>
<main>
<video id="v" controls playsinline autoplay muted>
<source src="/yayin.mp4" type="video/mp4">
</video>
<button onclick="v.muted=false;v.play()">SESİ AÇ</button>
</main>
<script>
const v=document.getElementById('v');
v.play().catch(()=>{});
</script>
</body>
</html>
""".encode("utf-8")

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        path = self.path.split("?", 1)[0]

        if path == "/":
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(PAGE)))
            self.end_headers()
            self.wfile.write(PAGE)
            return

        if path != "/yayin.mp4":
            self.send_error(404)
            return

        size = os.path.getsize(OUTPUT)
        start, end = 0, size - 1
        partial = False
        header = self.headers.get("Range")

        if header and header.startswith("bytes="):
            try:
                left, right = header[6:].split(",", 1)[0].split("-", 1)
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
            except (ValueError, IndexError):
                self.send_error(416)
                return

        length = end - start + 1
        self.send_response(206 if partial else 200)
        self.send_header("Content-Type", "video/mp4")
        self.send_header("Accept-Ranges", "bytes")
        self.send_header("Content-Length", str(length))

        if partial:
            self.send_header(
                "Content-Range",
                f"bytes {start}-{end}/{size}"
            )

        self.end_headers()

        with open(OUTPUT, "rb") as f:
            f.seek(start)
            remaining = length
            while remaining:
                data = f.read(min(256 * 1024, remaining))
                if not data:
                    break
                self.wfile.write(data)
                remaining -= len(data)

    def log_message(self, fmt, *args):
        log("[HTTP] " + (fmt % args))

def main():
    log("=== MP4 80 FPS BAŞLATILIYOR ===")

    if not check_port():
        raise RuntimeError("8090 portu başka bir işlem tarafından kullanılıyor.")

    convert()

    server = ThreadingHTTPServer((HOST, PORT), Handler)
    log("")
    log("OYNATICI HAZIR")
    log("http://127.0.0.1:8090/")
    log("MP4: " + OUTPUT)
    log("Sunucu çalışıyor. Durdurmak için CTRL+C.")

    server.serve_forever()

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        log("Sunucu durduruldu.")
    except Exception as e:
        log("HATA: " + str(e))
        raise
