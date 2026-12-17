# Geekflare plugin for Claude

Live web data and website diagnostics in Claude: web search, page scraping, website crawling, URL mapping, page metadata, brand data, screenshots, URL-to-PDF, and checks for uptime, DNS, TLS, redirects, broken links, load time and Lighthouse.

The plugin contains a skill (instructions for Claude) and a connection to the hosted Geekflare MCP server at `https://mcp.geekflare.com/mcp`. It has no scripts, hooks or other executable code.

## AI-generated output

Most tools return data straight from the page or the check. When you use `webScrape` with `aiPrompt` (summaries, structured extraction, listings, sentiment or keywords) or `search` with `groundedAnswer`, the answer is written by Google's Gemini 2.5 Flash-Lite model, which Geekflare calls through Google's Gemini API. The page or search result content is sent to that model to produce the result.

## Sign in

Claude opens your browser to sign in with your Geekflare account the first time you use a tool. There is no API key to manage. New accounts are free and include 500 credits a month.

## Try it

- "Scrape https://example.com and summarize it."
- "Take a full-page screenshot of https://example.com."
- "Check the DNS and TLS setup of example.com."

## Links

- [Documentation](https://docs.geekflare.com/mcp/overview)
- [Support](https://geekflare.com/contact/?product=api)
- [Privacy policy](https://geekflare.com/privacy/)
- [Terms](https://geekflare.com/terms/)

This branch is generated from [`main`](https://github.com/geekflare/geekflare-skills). Make changes there.
