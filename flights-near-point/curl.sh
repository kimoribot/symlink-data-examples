#!/usr/bin/env bash
# Real ADS-B aircraft near a point (here: Chicago O'Hare).
# Needs: export SYMLINK_KEY="sk_..."  (get a free key: see ../../README.md)
set -euo pipefail
curl -s "https://symlink.online/v1/flights/nearby?lat=41.97&lon=-87.90&radius_km=50&limit=2" \
  -H "X-API-Key: $SYMLINK_KEY" | python3 -m json.tool
