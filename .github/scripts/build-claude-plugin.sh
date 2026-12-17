#!/usr/bin/env bash
# Build the Claude-only plugin that the claude-plugin branch publishes.
# The Claude directory refuses the other clients' files in the repository root.
set -euo pipefail

out="${1:?usage: build-claude-plugin.sh <output directory>}"
root="$(cd "$(dirname "$0")/../.." && pwd)"

mkdir -p "$out/.claude-plugin"
jq '.icon = "./.claude-plugin/icon.png"' "$root/.claude-plugin/plugin.json" > "$out/.claude-plugin/plugin.json"
cp "$root/assets/logo.png" "$out/.claude-plugin/icon.png"
cp "$root/.mcp.json" "$out/.mcp.json"
cp -R "$root/skills" "$out/skills"
# The shared skill explains how to set up every client, including servers this
# plugin does not declare. The directory refuses that, so swap in a Claude-only
# Setup section.
skill="$out/skills/geekflare/SKILL.md"
grep -q '^## Setup$' "$skill" && grep -q '^## Choose the narrowest tool$' "$skill" || {
  echo "SKILL.md section headings changed; update build-claude-plugin.sh" >&2; exit 1; }
awk -v setup="$root/.github/claude-plugin/setup.md" '
  /^## Setup$/ { while ((getline line < setup) > 0) print line; skip = 1; next }
  /^## Choose the narrowest tool$/ { skip = 0 }
  !skip
' "$skill" > "$skill.tmp" && mv "$skill.tmp" "$skill"

# Drop the OpenClaw metadata (it asks for an API key; the plugin uses browser
# sign-in). It is the last block in the frontmatter.
awk 'NR == 1 { fm = 1 } fm && /^metadata:$/ { skip = 1; next } fm && NR > 1 && /^---$/ { skip = 0; fm = 0 } !skip' \
  "$skill" > "$skill.tmp" && mv "$skill.tmp" "$skill"
cp "$root/LICENSE" "$out/LICENSE.md"
cp "$root/.github/claude-plugin/README.md" "$out/README.md"
