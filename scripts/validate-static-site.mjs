import fs from "node:fs";
import path from "node:path";

const output = path.resolve("dist");
const dataPath = path.join(output, "destinations.json");
const fail = (message) => {
  console.error(`FAIL: ${message}`);
  process.exitCode = 1;
};

if (!fs.existsSync(dataPath)) {
  fail("dist/destinations.json is missing");
  process.exit();
}

const destinations = JSON.parse(fs.readFileSync(dataPath, "utf8"));
if (!Array.isArray(destinations) || destinations.length !== 21) {
  fail(`Expected 21 destinations, found ${Array.isArray(destinations) ? destinations.length : "non-array"}`);
}

const slugs = new Set();
for (const destination of destinations) {
  if (!destination.slug || slugs.has(destination.slug)) {
    fail(`Missing or duplicate slug: ${destination.slug ?? "(empty)"}`);
    continue;
  }
  slugs.add(destination.slug);

  const page = path.join(output, `${destination.slug}.html`);
  if (!fs.existsSync(page)) fail(`Missing destination page: ${destination.slug}.html`);

  if (!destination.image) {
    fail(`Missing image path for ${destination.slug}`);
    continue;
  }
  const resolvedUrl = new URL(destination.image, `https://rawanis.invalid/${destination.slug}.html`);
  const imageFile = path.join(output, decodeURIComponent(resolvedUrl.pathname).replace(/^\/+/, ""));
  if (!fs.existsSync(imageFile)) fail(`Missing image for ${destination.slug}: ${destination.image}`);
}

for (const required of ["index.html", "app.js", "style.css", "_headers", "robots.txt"]) {
  if (!fs.existsSync(path.join(output, required))) fail(`Missing required output file: ${required}`);
}

if (!process.exitCode) {
  console.log(`PASS: ${destinations.length} destinations, pages and image paths validated.`);
}
