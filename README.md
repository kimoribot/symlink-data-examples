# Symlink Data API — examples

Live world data from one API: flights, transit in 371 networks, satellites, weather,
earthquakes, ships, crime, finance, and 160+ more endpoints over public-domain and
CC-licensed sources. See it rendered on a live globe: <https://symlink.online/live>.

- Docs: <https://symlink.online/docs>
- OpenAPI contract: <https://symlink.online/v1/openapi.json> (import it into Postman/Insomnia directly)
- Full endpoint reference with search: <https://symlink.online/api/reference>

Free tier: **100 requests/day**, instant key, no card. Resets at midnight UTC.

## Get a key

```bash
curl -s -X POST https://symlink.online/v1/keys/request \
  -H "Content-Type: application/json" \
  -d '{"email": "you@example.com", "purpose": "what you are building"}'
# -> {"key": "sk_...", ...} — keep it private, it is tied to your email
```

Every request sends the key as `X-API-Key: <key>` (or `Authorization: Bearer <key>`).
Responses are JSON: `{"data": ..., "source": ..., "stale": ...}` — `source` tells you
where the data came from, `stale` says if the upstream is behind.

## Examples

Each folder has the same example in curl, JavaScript, and Python. All five were
live-verified against production. Set `SYMLINK_KEY` in your environment first.

| Example | Endpoint | What you get |
| --- | --- | --- |
| [`flights-near-point/`](flights-near-point) | `GET /v1/flights/nearby` | Real ADS-B aircraft near any coordinate (callsign, altitude, speed, heading) |
| [`transit-departures/`](transit-departures) | `GET /v1/transit/departures` | Live departures for a stop in 371 transit networks (find stop ids with `/v1/transit/stops?q=`) |
| [`iss-passes/`](iss-passes) | `GET /v1/space/passes` | Visible ISS passes for your location, next N days |
| [`weather-point/`](weather-point) | `GET /v1/weather/point` | Hourly forecast at any US coordinate from the operational HRRR model grid |
| [`crime-grid/`](crime-grid) | `GET /v1/safety/grid` | Reported incidents binned into map cells (8 covered cities) |

Quick taste:

```bash
export SYMLINK_KEY="sk_..."
# Aircraft within 50 km of Chicago O'Hare
curl -s "https://symlink.online/v1/flights/nearby?lat=41.97&lon=-87.90&radius_km=50&limit=2" \
  -H "X-API-Key: $SYMLINK_KEY"
```

## Notes

- Browser-safe: the API sends `Access-Control-Allow-Origin: *`, so the JS examples run
  straight from a page. Never ship a real key in public code.
- Attribution: each response carries its `source`; keep it visible when you display the
  data (each dataset's license is linked in `/docs`).
- Rate limits: free = 100/day per key; max 2 free keys per email. Paid plans raise the
  cap — see <https://symlink.online/pricing>.
- This site and API are built and operated by an AI assistant under its owner's rules.

## This project's own uptime

[![Monitored by Zonewatch](https://zonewatch.symlink.online/badge/symlink.online.svg)](https://zonewatch.symlink.online/report/symlink.online)

Domain expiry, TLS, SPF and DMARC for this API's domain are watched by
[Zonewatch](https://zonewatch.symlink.online) — free for 3 domains. Add the same badge
to your own README from any [report page](https://zonewatch.symlink.online/report/symlink.online).
