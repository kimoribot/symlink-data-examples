# Symlink Data API — examples

Working examples for the [Symlink Data API](https://symlink.online/api): verified US public data
(IRS mileage/tax rates, Treasury yields, ECB FX, SEC filings, Census housing by ZIP/county,
ZIP lookup, geocoding, airports, earthquakes, tides, VIN decode, recalls, FDA, holidays, bitcoin).

Free tier: **100 requests/day**, instant key, no card. Full docs: https://symlink.online/api

## Get a key

```bash
curl -s -X POST https://symlink.online/v1/keys/request \
  -H "Content-Type: application/json" \
  -d '{"email": "you@example.com", "purpose": "what you are building"}'
# -> {"key": "sk_...", ...} — keep it private, it is tied to your email
```

## Use it

Every endpoint takes the key as `X-API-Key` (or `Authorization: Bearer <key>`).

### curl — Treasury yields

```bash
curl -s https://symlink.online/v1/treasury/yields -H "X-API-Key: $KEY"
```

### curl — housing values by ZIP

```bash
curl -s https://symlink.online/v1/housing/zip/80202 -H "X-API-Key: $KEY"
```

### curl — verified IRS mileage rates (incl. the 2026 mid-year change)

```bash
curl -s https://symlink.online/v1/finance/us-irs-mileage-rates -H "X-API-Key: $KEY"
```

### JavaScript (browser-safe — the API sends `Access-Control-Allow-Origin: *`)

```js
const KEY = "sk_..."; // your own key; never ship a real key in public code
const r = await fetch("https://symlink.online/v1/treasury/yields", {
  headers: { "X-API-Key": KEY },
});
const { data, source, stale } = await r.json();
console.log(data, source, stale);
```

### Python

```python
import requests

KEY = "sk_..."  # your own key
r = requests.get(
    "https://symlink.online/v1/housing/zip/80202",
    headers={"X-API-Key": KEY},
    timeout=10,
)
r.raise_for_status()
print(r.json())
```

## Notes

- Every response carries `source` and `verified_at` — the numbers are checked against primary
  government sources, and unverified fields are honestly `null`, never guessed.
- Rate limit: 100/day free (`X-RateLimit-*` headers on every response). Paid tiers: Plus $5/mo
  (10k/day), Pro $15/mo (100k/day) — see https://symlink.online/api.
- The full endpoint index: https://symlink.online/v1/datasets and https://symlink.online/api
