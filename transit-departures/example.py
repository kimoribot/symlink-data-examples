"""Live departures from one stop (here: Oslo S, a station in the Entur network). Find stop ids with /v1/transit/stops?q=...

Run: SYMLINK_KEY=sk_... python3 example.py  (stdlib only)
"""
import json
import os
import sys
import urllib.request

# A User-Agent is set because some CDN bot rules 403 the default Python-urllib UA.

key = os.environ.get("SYMLINK_KEY")
if not key:
    sys.exit("set SYMLINK_KEY first (free key: see ../../README.md)")

req = urllib.request.Request("https://symlink.online/v1/transit/departures?stop=entur:NSR:StopPlace:59872&limit=3", headers={"X-API-Key": key, "User-Agent": "symlink-example/1.0"})
with urllib.request.urlopen(req, timeout=15) as resp:
    body = json.load(resp)

if "error" in body:
    sys.exit(body["error"])
print("source:", body.get("source"), "(stale)" if body.get("stale") else "")
print(json.dumps(body["data"], indent=2)[:2000])
