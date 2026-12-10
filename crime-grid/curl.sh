#!/usr/bin/env bash
# Reported incidents in Chicago binned into 0.05-degree map cells.
# Needs: export SYMLINK_KEY="sk_..."  (get a free key: see ../../README.md)
set -euo pipefail
curl -s "https://symlink.online/v1/safety/grid?city=chicago&cell=0.05" \
  -H "X-API-Key: $SYMLINK_KEY" | python3 -m json.tool
