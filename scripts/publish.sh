#!/usr/bin/env bash
# Rebuild the generated pages, then commit and push everything.
#
#   ./scripts/publish.sh "Add Agent Bill part 1"
set -euo pipefail
cd "$(dirname "$0")/.."

msg="${1:-Update site}"

echo "Building..."
python3 scripts/build.py

if [ -z "$(git status --porcelain)" ]; then
  echo "Nothing changed, nothing to push."; exit 0
fi

echo; git status --short; echo
git add -A
git commit -m "$msg"
git push origin main
echo "Pushed. Cloudflare will deploy it in a minute."
