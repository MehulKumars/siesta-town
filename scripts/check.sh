#!/usr/bin/env bash
# The one check: types, lint, tests and the build. GitHub and the push guard run exactly this.
set -euo pipefail
cd "$(dirname "$0")/.."
# Install again only when the lockfile has changed since the last time.
[[ node_modules/.package-lock.json -nt package-lock.json ]] || npm ci --no-fund
npm run test:types
npm run lint
npm run test:unit
npm run build
