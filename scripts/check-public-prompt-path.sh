#!/usr/bin/env bash
# Release gate: the public prompt must stay at the repository root of main,
# because https://raw.githubusercontent.com/nomad-turtle/travel-master-prompt/main/travel-master-prompt.md
# is the family share link. Fails if that path is missing on main.
# Usage: scripts/check-public-prompt-path.sh [git-ref]   (default: origin/main)
set -euo pipefail
ref="${1:-origin/main}"
path="travel-master-prompt.md"
if git cat-file -e "${ref}:${path}" 2>/dev/null && [ "$(git cat-file -t "${ref}:${path}")" = "blob" ]; then
  echo "OK: ${path} exists at the root of ${ref}"
  exit 0
fi
echo "FAIL: ${path} is missing from the root of ${ref}. Never rename or move it." >&2
exit 1
