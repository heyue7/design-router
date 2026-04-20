#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TARGET_ROOT="${1:-.}"
TARGET_DESIGNS_DIR="$TARGET_ROOT/.sff/designs"
ASSETS_DIR="$REPO_ROOT/assets/designs"

mkdir -p "$TARGET_DESIGNS_DIR"

for source_dir in "$ASSETS_DIR"/*; do
  [ -d "$source_dir" ] || continue

  slug="$(basename "$source_dir")"
  source_file="$source_dir/DESIGN.md"
  target_dir="$TARGET_DESIGNS_DIR/$slug"
  target_file="$target_dir/DESIGN.md"

  [ -f "$source_file" ] || continue

  mkdir -p "$target_dir"

  if [ -f "$target_file" ]; then
    echo "skip: $target_file"
    continue
  fi

  cp "$source_file" "$target_file"
  echo "installed: $target_file"
done
