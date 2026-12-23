"""Local relay between the Luau controls and a visible official YouTube player.

Run python tools/music.py, then press Connect on the YouTube tab.
No external packages. No media downloading. Optional YOUTUBE_API_KEY for search.
"""

import argparse
import html
import json
import math
import os
import re
import threading
import time
import urllib.parse
import urllib.request
import webbrowser
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HOST = "127.0.0.1"
PORT = 8765
VIDEO = re.compile(r"[a-zA-Z0-9_-]{11}")
STATES = {"idle", "playing", "paused", "blocked", "loading", "ended", "error"}
PAGE = """<!doctype html>
<html lang="en"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>YouTube player</title>
<style>
*{box-sizing:border-box} body{margin:0;color:#f4f2f8;background:#191919;font:16px/1.5 system-ui}
main{width:min(94vw,800px);margin:7vh auto;padding:24px;border-radius:22px;background:#1f1f1f}
h1{font-size:21px;margin:0 0 16px} #screen{width:100%;aspect-ratio:16/9;min-height:220px;border:0}
p{margin:15px 0 0;color:#cec0ed} button{padding:9px 16px;background:#323232;border:0;color:inherit;
border-radius:16px;cursor:pointer;font:inherit} small{color:#b4aebe}
</style>
<main><h1>YouTube player</h1><div id="screen"></div>
<p id="message" aria-live="polite">Connecting to YouTube…</p>
<small>Keep this page open while listening. Click the player if your browser blocks playback.</small>
<p><button id="restart">Reconnect</button></p></main>
<script>
const statusLine = document.getElementById("message");
document.getElementById("restart").onclick = () => location.reload();
let player, id = "", state = "idle", ready = false;
function update(next, message) {state = next; statusLine.textContent = message}
function execute(cmd) {
  const v=cmd.value;
  switch(cmd.op) {
  case "play":
    id=v.id;
    update("loading", "Opening video…");
    player.setVolume(Math.round(v.volume*100));
    player.loadVideoById(id);
    break;
  case "pause": player.pauseVideo(); break;
  case "resume": player.playVideo(); break;
  case "stop":
    if (v===id) {id="";player.stopVideo();update("idle","Choose a track in Roblox.")}
    break;
  case "seek": player.seekTo(v,true);break;
  case "volume": player.setVolume(Math.round(v*100));break;
  }
}
async function tick(){
  if(!ready)return;
  try {
    const payload={id,state,position:player.getCurrentTime()||0,duration:player.getDuration()||0};
    const r=await fetch("/poll",{method:"POST",
      headers:{"Content-Type":"application/json","X-Polymorph":"1"},body:JSON.stringify(payload)});
    if(!r.ok)throw Error();
    const response=await r.json();
    for(const cmd of response.commands)execute(cmd);
  } catch(e) {statusLine.textContent="Connection lost. Restart tools/music.py and reconnect."}
  setTimeout(tick,400);
}
window.onYouTubeIframeAPIReady=function(){
  player=new YT.Player("screen",{width:"100%",height:"100%",playerVars:{origin:location.origin,controls:1,playsinline:1},events:{
    onReady(){ready=true;update("idle","Connected. Choose a track in Roblox.");tick()},
    onAutoplayBlocked(){update("blocked","Press Play to allow playback.")},
    onError(e){update("error","This video could not be embedded. YouTube error "+e.data+".")},
    onStateChange(e){
      if(!id)return;
      if(e.data===1)update("playing","Playing");
      else if(e.data===2)update("paused","Paused");
      else if(e.data===0)update("ended","Finished");
      else if(e.data===3)update("loading","Buffering…");
    }
  }});
};
setTimeout(()=>{if(!ready)statusLine.textContent="YouTube has not loaded. Check access and reconnect."},14000);
</script>
<script src="https://www.youtube.com/iframe_api"></script></html>"""


def valid_id(value):
    return isinstance(value, str) and VIDEO.fullmatch(value) is not None


def number(value, maximum):
    if type(value) not in (int, float) or not math.isfinite(value) or not 0 <= value <= maximum:
        raise ValueError("Invalid position or volume")
    return value


def metadata(base, params, headers=None):
    url = base + "?" + urllib.parse.urlencode(params)
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers or {}), timeout=7) as reply:
        return json.loads(reply.read(512_000))


def external(op, value):
    if op == "title":
        if not valid_id(value):
            raise ValueError("Invalid video ID")
        result = metadata("https://www.youtube.com/oembed",
                          {"format": "json", "url": "https://www.youtube.com/watch?v=" + value})
        return {"title": str(result["title"])[:120]}
    if not isinstance(value, str) or not 0 < len(value) <= 240:
        raise ValueError("Invalid query")
    key = os.getenv("YOUTUBE_API_KEY")
    if not key:
        raise ValueError("Use YouTube search in your browser")
    result = metadata("https://www.googleapis.com/youtube/v3/search",
                      {"part": "snippet", "q": value, "type": "video", "videoEmbeddable": "true",
                       "maxResults": 15, "safeSearch": "moderate"}, {"X-Goog-Api-Key": key})
    items = [{"id": row["id"]["videoId"], "name": html.unescape(row["snippet"]["title"])[:120],
              "artist": html.unescape(row["snippet"]["channelTitle"])[:72]} for row in result["items"]]
    return {"items": items}


class Relay:
    def __init__(self):
        self.lock = threading.Lock()
        self.status = {}
        self.last = self.lookup = float("-inf")
        self.queue = []

    def poll(self, body):
        video = body.get("id")
        state = body.get("state")
        if (video != "" and not valid_id(video)) or state not in STATES:
            raise ValueError("Invalid player state")
        with self.lock:
            self.status = dict(id=video, state=state, position=number(body.get("position"), 10**8),
                               duration=number(body.get("duration"), 10**8))
            now = time.monotonic()
            commands, self.queue = (self.queue if now-self.last < 8 else []), []
            self.last = now
            return {"commands": commands}

    def handle(self, body):
        op, value = body.get("op"), body.get("value")
        with self.lock:
            now = time.monotonic()
            if now-self.last > 8:
                raise ValueError("Open the companion in your browser")
            if op == "status":
                return dict(self.status, search=bool(os.getenv("YOUTUBE_API_KEY")))
            if op in ("search", "title"):
                if now-self.lookup < 0.6:
                    raise ValueError("Please wait before another search")
                self.lookup = now
            else:
                if op == "play":
                    if not isinstance(value, dict) or not valid_id(value.get("id")):
                        raise ValueError("Invalid video ID")
                    value = dict(id=value["id"], volume=number(value.get("volume"), 1))
                    self.queue.clear()
                elif op in ("pause", "resume"):
                    value = None
                elif op in ("volume", "seek"):
                    value = number(value, 1 if op == "volume" else 10**8)
                elif op != "stop" or not valid_id(value):
                    raise ValueError("Unknown command")
                if len(self.queue) >= 24:
                    raise ValueError("Player is busy")
                self.queue.append({"op": op, "value": value})
                return {}
        try:
            return external(op, value)
        except Exception:
            raise ValueError("YouTube lookup unavailable") from None


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *_):
        pass

    def allowed(self):
        host = f"{HOST}:{self.server.server_port}"
        return self.headers.get("Host") == host and self.headers.get("Origin") in (None, "http://" + host)

    def send(self, code, data, kind="application/json"):
        body = (json.dumps(data) if kind == "application/json" else data).encode()
        self.send_response(code)
        self.send_header("Content-Type", kind + "; charset=utf-8")
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Frame-Options", "DENY")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Referrer-Policy", "strict-origin-when-cross-origin")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        if not self.allowed() or self.path != "/":
            self.send(404, {"ok": False})
            return
        self.send(200, PAGE, "text/html")

    def do_POST(self):
        if (not self.allowed() or self.path not in ("/api", "/poll")
                or self.headers.get("X-Polymorph") != "1"
                or self.headers.get_content_type() != "application/json"):
            self.send(403, {"ok": False})
            return
        try:
            size = int(self.headers.get("Content-Length", 0))
            if not 0 < size <= 4096:
                raise ValueError("Invalid request")
            body = json.loads(self.rfile.read(size))
            if not isinstance(body, dict):
                raise ValueError("Invalid request")
            relay = self.server.relay
            result = relay.poll(body) if self.path == "/poll" else relay.handle(body)
            self.send(200, dict(ok=True, **result))
        except (TypeError, ValueError, OverflowError, RecursionError):
            self.send(400, {"ok": False, "error": "Connect the player and check your request"})


def tests():
    """Exercise the actual loopback server and queue without contacting YouTube."""
    with ThreadingHTTPServer((HOST, 0), Handler) as server:
        server.relay = Relay()
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        root = f"http://{HOST}:{server.server_port}"

        def post(path, payload):
            req = urllib.request.Request(root + path, json.dumps(payload).encode(),
                                         {"X-Polymorph": "1", "Content-Type": "application/json"})
            with urllib.request.urlopen(req, timeout=3) as reply:
                return json.load(reply)

        try:
            with urllib.request.urlopen(root, timeout=3) as page:
                assert b"www.youtube.com/iframe_api" in page.read()
            idle = dict(id="", state="idle", position=0, duration=0)
            assert not post("/poll", idle)["commands"]
            assert post("/api", {"op": "status"})["state"] == "idle"
            value = {"id": "M7lc1UVf-VE", "volume": 0.25}
            assert post("/api", {"op": "play", "value": value})["ok"]
            assert post("/poll", idle)["commands"] == [{"op": "play", "value": value}]
            assert not post("/poll", idle)["commands"]
            for op, bad in [("play", {"id": "bad-id"}), ("seek", -10), ("volume", 2), ("other", "")]:
                try:
                    server.relay.handle({"op": op, "value": bad})
                except ValueError:
                    continue
                raise AssertionError(op)
            print("Music companion HTTP and command tests passed.")
        finally:
            server.shutdown()
            thread.join(timeout=3)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test", action="store_true", help="Run offline checks and exit")
    parser.add_argument("--no-browser", action="store_true", help="Only print the player URL")
    args = parser.parse_args()
    if args.test:
        tests()
    else:
        with ThreadingHTTPServer((HOST, PORT), Handler) as httpd:
            httpd.relay = Relay()
            address = f"http://{HOST}:{PORT}/"
            print(f"Open {address} and keep this page visible. Ctrl+C stops the companion.")
            if not args.no_browser:
                webbrowser.open(address)
            try:
                httpd.serve_forever()
            except KeyboardInterrupt:
                pass
