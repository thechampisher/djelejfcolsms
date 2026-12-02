#!/usr/bin/env python3
import json
import time
import subprocess
import urllib.request

STATUS = "http://127.0.0.1:8090/status"
PLAYLIST = "http://127.0.0.1:8090/live.m3u8"

def get_status():
    try:
        req = urllib.request.Request(
            STATUS,
            headers={"Cache-Control": "no-cache"}
        )
        with urllib.request.urlopen(req, timeout=3) as r:
            return json.loads(r.read().decode("utf-8"))
    except Exception:
        return None

def open_player():
    args = [
        "am", "start",
        "-a", "android.intent.action.VIEW",
        "-d", PLAYLIST,
        "-t", "application/vnd.apple.mpegurl"
    ]
    result = subprocess.run(
        args,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True
    )
    print("[ANDROID OYNATICI]", result.stdout.strip(), flush=True)
    if result.returncode:
        print("[HATA] Android oynatıcı açılamadı.", flush=True)

print("[VLC KÖPRÜSÜ] 8090 durum takibi başladı.", flush=True)
armed = True

while True:
    state = get_status()

    if not state:
        time.sleep(1)
        continue

    ready = (
        state.get("ready") is True
        and state.get("mode") == "hls"
        and state.get("segments", 0) > 0
    )

    if not ready:
        armed = True
        time.sleep(0.5)
        continue

    if armed:
        channel = state.get("channel", "")
        print("[İLK TS HAZIR]", channel, flush=True)
        print("[BEKLEME] 2 saniye...", flush=True)
        time.sleep(2)

        check = get_status()
        still_ready = (
            check
            and check.get("ready") is True
            and check.get("mode") == "hls"
            and check.get("channel", "") == channel
            and check.get("segments", 0) > 0
        )

        if still_ready:
            open_player()
            armed = False
        else:
            print("[YAYIN DEĞİŞTİ] Yeni TS bekleniyor.", flush=True)

    time.sleep(0.5)
