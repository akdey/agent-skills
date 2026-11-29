#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/akdey/agent-skills.git"
TARGET_DIR="${1:-.}"
TARGET_DIR="$(cd "$TARGET_DIR" 2>/dev/null && pwd || (mkdir -p "$TARGET_DIR" && cd "$TARGET_DIR" && pwd))"
DEST_SKILLS="$TARGET_DIR/.agents/skills"

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

TEMP_DIR=""
cleanup() {
  if [ -n "$TEMP_DIR" ] && [ -d "$TEMP_DIR" ]; then
    rm -rf "$TEMP_DIR"
  fi
}
trap cleanup EXIT

if [ -n "$SCRIPT_DIR" ] && [ -d "$SCRIPT_DIR/skills" ]; then
  SOURCE_SKILLS="$SCRIPT_DIR/skills"
else
  TEMP_DIR="$(mktemp -d)"
  echo "Cloning akdey/agent-skills..."
  git clone --depth 1 -q "$REPO_URL" "$TEMP_DIR"
  SOURCE_SKILLS="$TEMP_DIR/skills"
fi

mkdir -p "$DEST_SKILLS"

count=0
for skill_dir in "$SOURCE_SKILLS"/*/; do
  [ -d "$skill_dir" ] || continue
  skill_name="$(basename "$skill_dir")"
  rm -rf "$DEST_SKILLS/$skill_name"
  cp -R "$skill_dir" "$DEST_SKILLS/$skill_name"
  count=$((count + 1))
done

echo "Installed $count skills into $DEST_SKILLS"
ls -1 "$DEST_SKILLS"
