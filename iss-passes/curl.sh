#!/usr/bin/env bash
# Visible ISS passes over Denver for the next 2 days.
# Needs: export SYMLINK_KEY="sk_..."  (get a free key: see ../../README.md)
set -euo pipefail
curl -s "https://symlink.online/v1/space/passes?lat=39.74&lon=-104.99&days=2&visible_only=true" \
  -H "X-API-Key: $SYMLINK_KEY" | python3 -m json.tool
