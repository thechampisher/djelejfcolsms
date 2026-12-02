import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BASE = os.path.expanduser("~/hls-ts-indir")
VIDEO = os.path.join(BASE, "yayin.mp4")

HTML = """<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>ISA TV Oynatıcı</title>
<style>
body{margin:0;background:#101010;color:white;font-family:Arial;padding:15px}
h2{text-align:center;color:#00d084}
video{width:100%;background:black}
</style>
</head>
<body>
<h2>ISA TV HD</h2>
<video controls autoplay playsinline>
<source src="/yayin.mp4" type="video/mp4">
Tarayıcı video oynatmayı desteklemiyor.
</video>
</body>
</html>"""

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/":
            data = HTML.encode()
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            self.wfile.write(data)
            return

        if self.path != "/yayin.mp4":
            self.send_error(404)
            return

        if not os.path.isfile(VIDEO):
            self.send_error(404, "MP4 bulunamadı")
            return

        size = os.path.getsize(VIDEO)
        start, end = 0, size - 1
        range_header = self.headers.get("Range")

        if range_header:
            try:
                value = range_header.replace("bytes=", "").split("-")
                start = int(value[0]) if value[0] else 0
                end = int(value[1]) if value[1] else size - 1
                if start >= size or end < start:
                    self.send_error(416)
                    return
                end = min(end, size - 1)
            except ValueError:
                self.send_error(400)
                return

        length = end - start + 1
        self.send_response(206 if range_header else 200)
        self.send_header("Content-Type", "video/mp4")
        self.send_header("Accept-Ranges", "bytes")
        self.send_header("Content-Length", str(length))
        if range_header:
            self.send_header("Content-Range", f"bytes {start}-{end}/{size}")
        self.end_headers()

        with open(VIDEO, "rb") as f:
            f.seek(start)
            remaining = length
            while remaining:
                data = f.read(min(65536, remaining))
                if not data:
                    break
                self.wfile.write(data)
                remaining -= len(data)

    def log_message(self, fmt, *args):
        print("[PLAYER]", fmt % args, flush=True)

server = ThreadingHTTPServer(("127.0.0.1", 8090), Handler)
print("Oynatıcı hazır: http://127.0.0.1:8090/", flush=True)
server.serve_forever()
