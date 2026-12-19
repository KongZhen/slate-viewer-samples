#!/usr/bin/env zsh
# Open a given file—or the most recently modified supported AI output file in a folder—in Slate Viewer.
set -euo pipefail

target="${1:-.}"

if [[ -f "$target" ]]; then
  open -a "Slate" -- "$target"
  exit 0
fi

if [[ -d "$target" ]]; then
  setopt local_options null_glob extended_glob
  matches=(
    "$target"/*.{md,markdown,jsonl,ndjson,json,csv,tsv,yaml,yml,log,txt,text}(N.om)
    "$target"/*/*.{md,markdown,jsonl,ndjson,json,csv,tsv,yaml,yml,log,txt,text}(N.om)
  )
  if (( ${#matches[@]} == 0 )); then
    echo "No supported text/data files found in: $target" >&2
    exit 1
  fi
  latest="$(print -r -l -- "${matches[@]}" | while IFS= read -r f; do
    printf '%s\t%s\n' "$(stat -f '%m' -- "$f")" "$f"
  done | sort -rn | head -n 1 | cut -f2-)"
  echo "Opening latest file in Slate: $latest"
  open -a "Slate" -- "$latest"
  exit 0
fi

echo "Path not found: $target" >&2
exit 1
