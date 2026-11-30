#!/bin/sh
# Copies the NextEra Design System AI rule files into a project root.
# Usage:  sh <ds>/scripts/install-ai-rules.sh [target-dir]   (default: parent of the design system folder)
set -e
DS_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:-$(dirname "$DS_DIR")}"
DS_REL="$(python3 -c "import os,sys;print(os.path.relpath(sys.argv[1],sys.argv[2]))" "$DS_DIR" "$TARGET" 2>/dev/null || basename "$DS_DIR")"
MARK="<!-- nextera-design-system -->"

render() { sed "s#<ds>#$DS_REL#g" "$1"; }

add() {  # add <source> <dest> : append if dest exists and lacks the marker, else create
  src="$1"; dest="$TARGET/$2"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$dest" ] && grep -q "$MARK" "$dest"; then
    echo "skip   $2 (already installed)"
  elif [ -f "$dest" ]; then
    { printf '\n\n%s\n' "$MARK"; render "$src"; } >> "$dest"; echo "append $2"
  else
    { printf '%s\n' "$MARK"; render "$src"; } > "$dest"; echo "create $2"
  fi
}

add "$DS_DIR/AGENTS.md" "AGENTS.md"
add "$DS_DIR/.github/copilot-instructions.md" ".github/copilot-instructions.md"
add "$DS_DIR/.windsurfrules" ".windsurfrules"
# Cursor needs front matter first, so this one is always its own file
mkdir -p "$TARGET/.cursor/rules"
render "$DS_DIR/.cursor/rules/nextera-design-system.mdc" > "$TARGET/.cursor/rules/nextera-design-system.mdc"; echo "write  .cursor/rules/nextera-design-system.mdc"
if [ -f "$TARGET/CLAUDE.md" ] && grep -q "@AGENTS.md" "$TARGET/CLAUDE.md"; then
  echo "skip   CLAUDE.md (already imports AGENTS.md)"
else
  printf '\n%s\nUI work must follow the NextEra Design System.\n@AGENTS.md\n' "$MARK" >> "$TARGET/CLAUDE.md"; echo "update CLAUDE.md"
fi
echo "Done. Design system path used in rules: $DS_REL"
