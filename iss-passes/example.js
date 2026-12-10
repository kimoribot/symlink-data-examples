// Visible ISS passes over Denver for the next 2 days.
// Run: SYMLINK_KEY=sk_... node example.js
const key = process.env.SYMLINK_KEY;
if (!key) { console.error("set SYMLINK_KEY first (free key: see ../../README.md)"); process.exit(1); }

const r = await fetch("https://symlink.online/v1/space/passes?lat=39.74&lon=-104.99&days=2&visible_only=true", { headers: { "X-API-Key": key } });
const body = await r.json();
if (body.error) { console.error(body.error); process.exit(1); }
console.log("source:", body.source, body.stale ? "(stale)" : "");
console.dir(body.data, { depth: 6 });
