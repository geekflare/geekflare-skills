"""Adapt the shared skill for the Claude plugin branch.

The Claude directory refuses plugin text that adds servers the plugin does not
declare, and text with shell commands, variables or settings names. The shared
skill covers every client, so swap in Claude-only sections and drop the rest.
"""
import re
import sys
from pathlib import Path

out, sections = Path(sys.argv[1]), Path(sys.argv[2])
skill = out / "skills/geekflare/SKILL.md"
text = skill.read_text()

# The OpenClaw metadata asks for an API key; the plugin uses browser sign-in.
text, n = re.subn(r"\nmetadata:\n(?:[ \t].*\n)+(?=---\n)", "\n", text, count=1)
assert n == 1, "SKILL.md frontmatter changed: metadata block not found"

replace = {
    "How to reach Geekflare": (sections / "how-to-reach.md").read_text(),
    "Setup": (sections / "setup.md").read_text(),
    "REST API": "",
}
parts = re.split(r"(?m)^(?=## )", text)
found = set()
for i, part in enumerate(parts):
    title = part.splitlines()[0][3:].strip() if part.startswith("## ") else None
    if title in replace:
        parts[i] = replace[title]
        found.add(title)
missing = set(replace) - found
assert not missing, f"SKILL.md sections not found: {missing}"
text = "".join(parts)

edits = [
    ("| 401 / invalid key | Ask the user to reconnect and sign in again, or to set or fix `GEEKFLARE_API_KEY`. Do not retry. |",
     "| 401 / not signed in | Ask the user to reconnect the Geekflare server and sign in again. Do not retry. |"),
    (" Otherwise retry once; for `lighthouse` or heavy pages, increase `requestTimeoutMs` in the server config. Then report the failure.",
     " Otherwise retry once, then report the failure."),
    ("- Dashboard and API key: <https://dash.geekflare.com>", "- Dashboard: <https://dash.geekflare.com>"),
]
for old, new in edits:
    assert text.count(old) == 1, f"SKILL.md text changed: {old[:50]}"
    text = text.replace(old, new)
skill.write_text(text)

tools = out / "skills/geekflare/references/tools.md"
t = tools.read_text()
old = "(`https://mcp.geekflare.com/{API_KEY}/mcp`)"
assert t.count(old) == 1, "tools.md server address changed"
tools.write_text(t.replace(old, "(`https://mcp.geekflare.com/mcp`)"))
