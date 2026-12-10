#!/usr/bin/env bash
# Hourly forecast at a US coordinate (Denver) from the operational HRRR grid.
# Needs: export SYMLINK_KEY="sk_..."  (get a free key: see ../../README.md)
set -euo pipefail
curl -s "https://symlink.online/v1/weather/point?lat=39.74&lon=-104.99&hours=3" \
  -H "X-API-Key: $SYMLINK_KEY" | python3 -m json.tool
