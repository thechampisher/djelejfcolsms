import ast
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

SOURCE = Path("hls_queue.py")
HOST = "127.0.0.1"
PORT = 8091
UPSTREAM_HOST = "127.0.0.1"
UPSTREAM_PORT = 8090

def extract_html():
    tree = ast.parse(SOURCE.read_text(encoding="utf-8"))
    for node in ast.walk(tree):
        if isinstance(node, ast.Assign):
            names = [
                target.id for target in node.targets
                if isinstance(target, ast.Name)
            ]
            if "HTML" in names:
                value = ast.literal_eval(node.value)
                if isinstance(value, str):
                    if "HLS HATA" not in value:
                        raise RuntimeError(
                            "HTML içinde teşhis kodu bulunamadı."
                        )
                    return value.encode("utf-8")
    raise RuntimeError("hls_queue.py içinde HTML sabiti bulunamadı.")

PAGE = extract_html()

class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.0"

    def log_message(self, fmt, *args):
        print("[8091]", fmt % args, flush=True)

    def do_GET(self):
        if self.path.split("?", 1)[0] == "/":
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(PAGE)))
            self.send_header("Cache-Control", "no-store")
            self.end_headers()
            self.wfile.write(PAGE)
            return
        self.proxy("GET")

    def do_HEAD(self):
        self.proxy("HEAD")

    def do_POST(self):
        self.proxy("POST")

    def do_OPTIONS(self):
        self.proxy("OPTIONS")

    def proxy(self, method):
        length = int(self.headers.get("Content-Length", "0") or 0)
        body = self.rfile.read(length) if length else None
        conn = http.client.HTTPConnection(
            UPSTREAM_HOST, UPSTREAM_PORT, timeout=60
        )
        try:
            headers = {}
            for key in ("Content-Type", "Range", "Accept", "User-Agent"):
                if self.headers.get(key):
                    headers[key] = self.headers[key]

            conn.request(method, self.path, body=body, headers=headers)
            response = conn.getresponse()

            self.send_response(response.status, response.reason)

            for key, value in response.getheaders():
                if key.lower() not in (
                    "connection", "transfer-encoding",
                    "keep-alive", "content-encoding"
                ):
                    self.send_header(key, value)

            self.send_header("Connection", "close")
            self.end_headers()

            if method != "HEAD":
                while True:
                    chunk = response.read(65536)
                    if not chunk:
                        break
                    self.wfile.write(chunk)

        except Exception as exc:
            print("[PROXY HATA]", repr(exc), flush=True)
            try:
                self.send_error(502, "8090 bağlantı hatası")
            except Exception:
                pass
        finally:
            conn.close()

if __name__ == "__main__":
    server = ThreadingHTTPServer((HOST, PORT), Handler)
    print("Chrome teşhis sunucusu:", f"http://{HOST}:{PORT}/", flush=True)
    print("Ana yayın sunucusu korunuyor:", UPSTREAM_PORT, flush=True)
    server.serve_forever()
