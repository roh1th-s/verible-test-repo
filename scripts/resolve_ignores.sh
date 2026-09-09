#!/usr/bin/sh

set -e
shopt -s nullglob globstar

# 1. Candidate files
candidates=(RTL/**/*.v RTL/**/*.sv TB/**/*.v TB/**/*.sv)

# 2. Load glob patterns from .veribleignore (# comments, blank lines ignored)
ignore_patterns=()
if [[ -f .veribleignore ]]; then
  while IFS= read -r line; do
    # Strip comments
    line="${line%%#*}"

    # Strip leading / trailing whitespace
    line="$(echo "$line" | xargs)"

    # Skip empty lines after the above stripping
    [[ -z "$line" ]] && continue

    ignore_patterns+=("$line")
  done < .veribleignore
fi

# 3. Filter
kept=()
for f in "${candidates[@]}"; do
  # Check if file exists
  [[ -f "$f" ]] || continue
  ignored=false
  for pat in "${ignore_patterns[@]}"; do
    # Use bash glob matching to check if the file matches the ignore pattern
    [[ "$f" == $pat ]] && { ignored=true; break; }
  done
  $ignored || kept+=("$f")
done

# echo "Kept ${#kept[@]} of ${#candidates[@]} candidate files"

files_str="${kept[*]}"

echo "$files_str"

#{
#  echo "files<<VERIBLE_FILES_EOF"
#  echo "$files_str"
#  echo "VERIBLE_FILES_EOF"
#} >> "$GITHUB_OUTPUT"
