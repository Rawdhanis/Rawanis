#!/usr/bin/env bash
set -euo pipefail

# Assemble RAWANIS into Cloudflare Pages' output directory.
# This script does not modify source files and uses no paid API or dependency.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="${ROOT_DIR}/dist"

if [[ ! -f "${ROOT_DIR}/RAWANIS-EVOLUTION/index.html" ]]; then
  echo "ERROR: RAWANIS-EVOLUTION/index.html is missing." >&2
  exit 1
fi

if [[ ! -f "${ROOT_DIR}/RAWANIS-EVOLUTION/destinations.json" ]]; then
  echo "ERROR: RAWANIS-EVOLUTION/destinations.json is missing." >&2
  exit 1
fi

if [[ ! -d "${ROOT_DIR}/Assets/Destinations" ]]; then
  echo "ERROR: Assets/Destinations directory is missing." >&2
  exit 1
fi

rm -rf "${OUTPUT_DIR}"
mkdir -p "${OUTPUT_DIR}"

# Copy the existing static experience without changing the source tree.
cp -R "${ROOT_DIR}/RAWANIS-EVOLUTION/." "${OUTPUT_DIR}/"
cp -R "${ROOT_DIR}/Assets" "${OUTPUT_DIR}/Assets"

# Cloudflare Pages reads these files from the root of the build output.
cat > "${OUTPUT_DIR}/_headers" <<'HEADERS'
/*
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
  X-Frame-Options: DENY
  Permissions-Policy: camera=(), microphone=(), geolocation=()
HEADERS

cat > "${OUTPUT_DIR}/robots.txt" <<'ROBOTS'
User-agent: *
Allow: /
# Add the final sitemap URL after the production hostname is approved.
ROBOTS

# Basic output sanity checks.
test -s "${OUTPUT_DIR}/index.html"
test -s "${OUTPUT_DIR}/app.js"
test -s "${OUTPUT_DIR}/style.css"
test -s "${OUTPUT_DIR}/destinations.json"

echo "RAWANIS static output prepared at: ${OUTPUT_DIR}"
echo "Source files were not modified."
