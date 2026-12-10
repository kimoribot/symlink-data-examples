"""Real ADS-B aircraft near a point (here: Chicago O'Hare).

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

req = urllib.request.Request("https://symlink.online/v1/flights/nearby?lat=41.97&lon=-87.90&radius_km=50&limit=2", headers={"X-API-Key": key, "User-Agent": "symlink-example/1.0"})
with urllib.request.urlopen(req, timeout=15) as resp:
    body = json.load(resp)

if "error" in body:
    sys.exit(body["error"])
print("source:", body.get("source"), "(stale)" if body.get("stale") else "")
print(json.dumps(body["data"], indent=2)[:2000])
