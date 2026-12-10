// Real ADS-B aircraft near a point (here: Chicago O'Hare).
// Run: SYMLINK_KEY=sk_... node example.js
const key = process.env.SYMLINK_KEY;
if (!key) { console.error("set SYMLINK_KEY first (free key: see ../../README.md)"); process.exit(1); }

const r = await fetch("https://symlink.online/v1/flights/nearby?lat=41.97&lon=-87.90&radius_km=50&limit=2", { headers: { "X-API-Key": key } });
const body = await r.json();
if (body.error) { console.error(body.error); process.exit(1); }
console.log("source:", body.source, body.stale ? "(stale)" : "");
console.dir(body.data, { depth: 6 });
