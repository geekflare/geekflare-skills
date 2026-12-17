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
python3 "$root/.github/scripts/claude-skill.py" "$out" "$root/.github/claude-plugin/sections"
cp "$root/LICENSE" "$out/LICENSE.md"
cp "$root/.github/claude-plugin/README.md" "$out/README.md"
