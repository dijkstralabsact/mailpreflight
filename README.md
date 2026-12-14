# MailPreflight
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-dijkstralabsact-mailpreflight-e2feec49/badge.svg)](https://www.tensorblock.co/mcp/servers/github-dijkstralabsact-mailpreflight-e2feec49)


Client-side HTML email preflight linter, Gmail 102KB clip-line finder, Outlook VML button generator, dark-mode contrast analyzer, and local MCP server (`io.github.dijkstralabsact/email-preflight-mcp`).

- **Live Web Studio (free, zero login, 100% browser-side):** https://dijkstralabsact.github.io/mailpreflight/
- **Official MCP Registry ID:** `io.github.dijkstralabsact/email-preflight-mcp`

## Glama MCP Listing

<a href="https://glama.ai/mcp/servers/dijkstralabsact/mailpreflight">
  <img width="380" height="200" src="https://glama.ai/mcp/servers/dijkstralabsact/mailpreflight/badge" alt="MailPreflight MCP server" />
</a>

You can browse all four tool schemas, check the quality score, and test the server online using [Glama MCP Inspector](https://glama.ai/mcp/servers/dijkstralabsact/mailpreflight).

## Why this exists

Testing HTML email changes usually means waiting on slow cloud screenshot queues or paying hundreds per month for a rendering suite just to catch basic mistakes before sending. MailPreflight runs deterministic static checks locally in milliseconds with zero API keys and zero data leaving your machine.

Both the Web Studio and the MCP server share the exact same TypeScript engine, backed by a curated 117-rule subset of the official MIT `caniemail` dataset.

## What it checks and fixes

1. **Exact Gmail 102KB Clip-Line Finder (`audit_email_html`)**: Measures exact UTF-8 byte length (using `TextEncoder`, handling multi-byte Unicode and emoji accurately) against Gmail's 104,448-byte cutoff and returns the exact 1-based line number and snippet where Gmail slices the message.
2. **Client Compatibility Matrix (`caniemail`)**: Scans `<style>` blocks, inline `style="..."` attributes, HTML tags, and image formats (`svg`, `webp`, `avif`, `data:image` base64) across Outlook Windows (Word engine), Gmail (Web, Android, iOS), Apple Mail, and Yahoo Mail.
3. **MSO-Safe Gmail Minifier (`minify_for_gmail`)**: Strips standard HTML comments, CSS comments, and redundant whitespace to get bloated templates under 102KB while preserving every `<!--[if mso]>...<![endif]-->` and `<!--[if !mso]><!-->...<!--<![endif]-->` conditional block and `<pre>` block intact.
4. **Outlook Bulletproof VML Button Generator (`fix_outlook_button_vml`)**: Builds production `<!--[if mso]><v:roundrect ...>` markup paired with a clean non-MSO `<a>` fallback (`mso-hide:all`) and exact `arcsize` math.
5. **3-Engine Dark-Mode Contrast Checker (`check_dark_mode_contrast`)**: Checks for `color-scheme` meta tags, `@media (prefers-color-scheme: dark)`, transparent PNG/SVG logos without backgrounds, hardcoded `#ffffff`/`#000000` inversion risks, and WCAG AA contrast simulations under Apple Mail Native, Gmail Android Partial Invert, and Outlook.com Full Invert.

## Install the MCP server (`email-preflight-mcp`)

The MCP server runs locally over `stdio` with zero network requests and zero API keys.

### Option 1: npx (directly from GitHub, zero install)

```bash
npx -y github:dijkstralabsact/mailpreflight
```

### Option 2: Docker (GHCR OCI image)

```bash
docker run -i --rm ghcr.io/dijkstralabsact/email-preflight-mcp:1.0.0
```

### Claude Desktop config (`claude_desktop_config.json`)

Using npx:

```json
{
  "mcpServers": {
    "mailpreflight": {
      "command": "npx",
      "args": ["-y", "github:dijkstralabsact/mailpreflight"]
    }
  }
}
```

Using Docker:

```json
{
  "mcpServers": {
    "mailpreflight": {
      "command": "docker",
      "args": ["run", "-i", "--rm", "ghcr.io/dijkstralabsact/email-preflight-mcp:1.0.0"]
    }
  }
}
```

### Cursor / Windsurf config (`.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "mailpreflight": {
      "command": "npx",
      "args": ["-y", "github:dijkstralabsact/mailpreflight"]
    }
  }
}
```

## MCP tools reference

| Tool | Input | Output |
| :--- | :--- | :--- |
| `audit_email_html` | `{ html: string }` | Score (0-100), exact Gmail byte/clip-line info, line-numbered issues with fix hints, per-client scores, summary counts. |
| `fix_outlook_button_vml` | `{ label, href, bgColor?, textColor?, width?, height?, borderRadius?, fontSize?, fontFamily? }` | Production VML `<v:roundrect>` + HTML fallback snippet and implementation notes. |
| `check_dark_mode_contrast` | `{ html: string }` | Dark-mode score, meta/CSS flags, transparent logo risks, WCAG contrast pairs across Apple Mail, Gmail Android, and Outlook.com. |
| `minify_for_gmail` | `{ html: string }` | Minified HTML, original/minified byte counts, bytes saved, `under102Kb` boolean, and count of preserved MSO conditional blocks. |

## Pro Pack (Optional)

Need 25 pre-audited Outlook VML, dark-mode, and Gmail-safe HTML email components plus a printable Agency QA Checklist? See the Pro Pack link inside the [Live Web Studio](https://dijkstralabsact.github.io/mailpreflight/).

## License

MIT. Compatibility data derived from the MIT-licensed [Can I email](https://www.caniemail.com/) project.
