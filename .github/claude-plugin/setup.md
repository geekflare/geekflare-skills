## Setup

This plugin connects Claude to the Geekflare MCP server it declares, named `geekflare`. The first time a Geekflare tool is used, Claude opens the browser so the user can sign in to their Geekflare account (free sign-up: <https://auth.geekflare.com/register?service=geekflare_api>) and approve the connection. No API key is needed.

If the Geekflare tools are missing, ask the user to check that the Geekflare plugin is installed and enabled. In Claude Code they can run `/mcp` and sign in to `geekflare`; in Claude they can open **Customize > Connectors** and connect Geekflare there.

