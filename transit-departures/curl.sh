#!/usr/bin/env bash
# Live departures from one stop (here: Oslo S, a station in the Entur network). Find stop ids with /v1/transit/stops?q=...
# Needs: export SYMLINK_KEY="sk_..."  (get a free key: see ../../README.md)
set -euo pipefail
curl -s "https://symlink.online/v1/transit/departures?stop=entur:NSR:StopPlace:59872&limit=3" \
  -H "X-API-Key: $SYMLINK_KEY" | python3 -m json.tool
