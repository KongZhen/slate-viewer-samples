#!/usr/bin/env zsh
# Open a given file—or the most recently modified supported AI output file in a folder—in Slate Viewer.
set -euo pipefail

target="${1:-.}"

if [[ -f "$target" ]]; then
  open -a "Slate" "$target"
  exit 0
fi

if [[ -d "$target" ]]; then
  latest="$(find "$target" -maxdepth 2 -type f \( -name '*.md' -o -name '*.jsonl' -o -name '*.ndjson' -o -name '*.json' -o -name '*.csv' -o -name '*.tsv' -o -name '*.yaml' -o -name '*.yml' -o -name '*.log' -o -name '*.txt' \) -print0 | xargs -0 ls -t 2>/dev/null | head -n 1)"
  if [[ -z "${latest:-}" ]]; then
    echo "No supported text/data files found in: $target" >&2
    exit 1
  fi
  echo "Opening latest file in Slate: $latest"
  open -a "Slate" "$latest"
  exit 0
fi

echo "Path not found: $target" >&2
exit 1
