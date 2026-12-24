#!/usr/bin/env bash
# Start a new post: creates its folder from the template and adds it to posts.json as a draft.
#
#   ./scripts/new-post.sh SERIES SLUG "Title" "One-line summary" [PART]
#
#   ./scripts/new-post.sh agent-bill part-1-read-the-bill "Read the bill before cutting it" "Where the money goes in one real case." 1
#   ./scripts/new-post.sh notes 2027-01-first-note "A short note" "What it is about."
set -euo pipefail
cd "$(dirname "$0")/.."

if [ $# -lt 4 ]; then
  sed -n '2,8p' "$0"; exit 1
fi

args=(--series "$1" --slug "$2" --title "$3" --summary "$4")
[ $# -ge 5 ] && args+=(--part "$5")

python3 scripts/build.py add "${args[@]}"
