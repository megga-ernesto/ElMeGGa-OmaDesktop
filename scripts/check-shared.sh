#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
shared_dir="$root_dir/shared"
plugins_dir="${OMARCHY_PLUGINS_DIR:-$HOME/.config/omarchy/plugins}"

status=0
for file in "$shared_dir"/*; do
  name="$(basename "$file")"
  expected="$(sha256sum "$file" | awk '{print $1}')"
  for plugin in elmegga.omaconnect elmegga.omaplayer elmegga.omaupdate elmegga.omavitals-monitor elmegga.omaweather; do
    target="$plugins_dir/$plugin/$name"
    if [[ ! -f "$target" ]]; then
      echo "MISSING: $target"
      status=1
      continue
    fi
    actual="$(sha256sum "$target" | awk '{print $1}')"
    if [[ "$actual" != "$expected" ]]; then
      echo "MISMATCH: $target"
      status=1
    fi
  done
done

if [[ "$status" -eq 0 ]]; then
  echo "OK: all 5 plugins match shared/ byte-for-byte."
fi
exit "$status"
