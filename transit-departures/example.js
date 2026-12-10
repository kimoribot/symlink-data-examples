// Live departures from one stop (here: Oslo S, a station in the Entur network). Find stop ids with /v1/transit/stops?q=...
// Run: SYMLINK_KEY=sk_... node example.js
const key = process.env.SYMLINK_KEY;
if (!key) { console.error("set SYMLINK_KEY first (free key: see ../../README.md)"); process.exit(1); }

const r = await fetch("https://symlink.online/v1/transit/departures?stop=entur:NSR:StopPlace:59872&limit=3", { headers: { "X-API-Key": key } });
const body = await r.json();
if (body.error) { console.error(body.error); process.exit(1); }
console.log("source:", body.source, body.stale ? "(stale)" : "");
console.dir(body.data, { depth: 6 });
