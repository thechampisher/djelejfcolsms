import ast
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

tree = ast.parse(Path("hls_queue.py").read_text(encoding="utf-8"))
html = None
for node in ast.walk(tree):
    if isinstance(node, ast.Assign):
        if any(isinstance(t, ast.Name) and t.id == "HTML" for t in node.targets):
            html = ast.literal_eval(node.value)
            break
if not isinstance(html, str):
    raise RuntimeError("HTML bulunamadı")

probe = r"""
<style>
#diag{position:fixed;z-index:999999;left:5px;right:5px;bottom:5px;
background:#111;color:#0f0;padding:10px;font:13px monospace;
white-space:pre-wrap;max-height:45vh;overflow:auto;border:2px solid #0f0}
</style>
<div id="diag">Chrome teşhisi başlatılıyor...</div>
<script>
(function(){
 const box=document.getElementById("diag");
 const lines=[];
 function log(s){lines.push(String(s));if(lines.length>18)lines.shift();
 box.textContent=lines.join("\\n");}
 window.addEventListener("error",e=>{
   log("JS ERROR: "+e.message+" | "+e.filename+":"+e.lineno);
 });
 window.addEventListener("unhandledrejection",e=>{
   log("PROMISE ERROR: "+String(e.reason));
 });
 const script=document.querySelector('script[src*="hls.min.js"]');
 if(script){
   script.addEventListener("load",()=>log("CDN: hls.js YÜKLENDİ"));
   script.addEventListener("error",()=>log("CDN ERROR: hls.js yüklenemedi"));
 }
 let count=0;
 const timer=setInterval(()=>{
   count++;
   const v=document.getElementById("video");
   const h=window.Hls;
   log("Kontrol "+count+
     " | Hls="+!!h+
     " | HlsSupported="+(h? h.isSupported():"yok")+
     " | MSE="+!!window.MediaSource+
     " | NativeHLS="+(v?v.canPlayType("application/vnd.apple.mpegurl"):"video yok")+
     " | readyState="+(v?v.readyState:"-")+
     " | networkState="+(v?v.networkState:"-")+
     " | paused="+(v?v.paused:"-")+
     " | currentTime="+(v?v.currentTime:"-")+
     " | error="+(v&&v.error?v.error.code:"yok"));
   if(count>=12)clearInterval(timer);
 },1000);
})();
</script>
"""
html = html.replace("</body>", probe + "\n</body>")
PAGE = html.encode()

class Handler(BaseHTTPRequestHandler):
    def log_message(self, fmt, *args):
        print("[8092]", fmt % args, flush=True)
    def do_GET(self):
        if self.path.split("?",1)[0] == "/":
            self.send_response(200)
            self.send_header("Content-Type","text/html; charset=utf-8")
            self.send_header("Content-Length",str(len(PAGE)))
            self.send_header("Cache-Control","no-store")
            self.end_headers()
            self.wfile.write(PAGE)
        else:
            self.proxy("GET")
    def do_POST(self):
        self.proxy("POST")
    def proxy(self, method):
        body = self.rfile.read(int(self.headers.get("Content-Length",0) or 0))
        c=http.client.HTTPConnection("127.0.0.1",8090,timeout=90)
        try:
            c.request(method,self.path,body=body,headers={
                k:v for k,v in self.headers.items()
                if k.lower() in ("content-type","range","user-agent","accept")
            })
            r=c.getresponse()
            self.send_response(r.status)
            for k,v in r.getheaders():
                if k.lower() not in ("connection","transfer-encoding","content-encoding"):
                    self.send_header(k,v)
            self.end_headers()
            if method!="HEAD":
                while True:
                    data=r.read(65536)
                    if not data: break
                    self.wfile.write(data)
        except Exception as e:
            print("PROXY HATA:",repr(e),flush=True)
            try:self.send_error(502,str(e))
            except Exception:pass
        finally:c.close()

print("Chrome teşhis: http://127.0.0.1:8092/",flush=True)
ThreadingHTTPServer(("127.0.0.1",8092),Handler).serve_forever()
