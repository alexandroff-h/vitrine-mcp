# Vitrine MCP: your Mac design references for Claude Code, Codex and Cursor

[![Listed on mcpservers.org](https://mcpservers.org/badge.svg)](https://mcpservers.org/servers/alexandroff-h/vitrine-mcp)

[Vitrine for Mac](https://www.joinvitrine.com) keeps your design references on boards: sites, screenshots, screen recordings and code components, with notes on why you saved them. It comes with a local MCP server, so Claude Code, Codex, Cursor, Claude Desktop, Grok and other MCP apps can look at those references before they build.

![A Vitrine board with sections named hero, motion, cards and type, and pricing. A label at the bottom says Claude Code is editing this canvas.](images/agent-at-work.webp)

This repo is the setup guide. Vitrine is a paid app with a free 7-day trial, and its source isn't public. The MCP server is inside the app, so there's no separate package to install. It's listed in the official MCP Registry as `io.github.alexandroff-h/vitrine-mcp`.

## Set it up

1. [Download Vitrine](https://www.joinvitrine.com/download) and move it to Applications. You need a Mac with Apple Silicon and macOS 15 or later.
2. In Vitrine, open **Help → Connect Your AI**, or **Settings › Agents**, and pick your agent. Vitrine sets up Codex and Claude Desktop itself. For Claude Code it copies the command below.

### Claude Code

```sh
claude mcp add --scope user vitrine -- '/Applications/Vitrine.app/Contents/MacOS/CanvasMCPBridge'
```

`--scope user` makes Vitrine available in all your projects. Start a new session afterwards.

### Codex

```sh
codex mcp add vitrine -- '/Applications/Vitrine.app/Contents/MacOS/CanvasMCPBridge'
```

Or add it to `~/.codex/config.toml` yourself:

```toml
[mcp_servers.vitrine]
command = "/Applications/Vitrine.app/Contents/MacOS/CanvasMCPBridge"
args = []
```

Quit Codex with ⌘Q, open it again and start a new chat.

### Cursor, Claude Desktop and other MCP apps

For Cursor, the file is `~/.cursor/mcp.json`. If it already lists other servers, add only the `vitrine` part.

```json
{
  "mcpServers": {
    "vitrine": {
      "command": "/Applications/Vitrine.app/Contents/MacOS/CanvasMCPBridge",
      "args": []
    }
  }
}
```

Then quit the app with ⌘Q and open it again.

For Claude Desktop there's also an extension file: download [vitrine-mcp.mcpb](https://github.com/alexandroff-h/vitrine-mcp/releases/latest/download/vitrine-mcp.mcpb) and open it. It starts the server inside Vitrine and downloads nothing, so you still need the app.

### Check that it works

Ask your agent:

> What's on my Vitrine board?

It should name the board you have open and what's on it. If Vitrine is closed, the first call opens it.

## Hand over a few references

Select cards and notes on a board, press **Copy Link**, and paste the link into your prompt:

> Build the pricing section from canvas://context/7f3a. Look at every reference and read the notes before you write anything.

You can also name the board: "Use my Vitrine board Tender as the style reference."

![A Vitrine board with design references grouped into sections](images/board-light.webp)

## Tools

| Your agent can | With |
|---|---|
| Open a link you copied and see every reference and note in it | `resolve_context_pin` |
| Look at pictures, up to 12 at once | `get_asset_images` |
| See a video as up to 24 frames in order | `get_motion_storyboard` |
| Read the source of a saved component (React, HTML, SVG, SwiftUI) | `get_asset_source` |
| Search your whole library | `search_assets` |
| Read a board with its sections and notes | `get_board` |
| Save a page or a video from a link | `import_from_url` |
| Move, group and annotate things on a board | `apply_board_patch` |
| Take back a change | `undo_operation` |

## Questions

**Does Vitrine upload my library?** No. The library and the MCP server are on your Mac. When your agent looks at a picture, that picture goes to the company behind the agent, like anything else you show it.

**Can the agent change my boards?** Yes. It can save, move and annotate things, and you can undo any of it.

**What does it cost?** $10 a month, $90 a year or $199 once, after a free 7-day trial. See [pricing](https://www.joinvitrine.com/pricing).

**The agent says it has no Vitrine tools.** Start a new session. Agents read their MCP list when they start. If Vitrine isn't in Applications, copy the command from Settings › Agents, which has the right path in it.

**Is this the only project called Vitrine?** No, there are unrelated projects with the same name. This one is Vitrine for Mac, from [joinvitrine.com](https://www.joinvitrine.com).

## More

- [The full setup page](https://www.joinvitrine.com/mcp)
- [How to give Claude Code design references](https://www.joinvitrine.com/guides/give-claude-code-design-references)
- [The same prompt, with and without a board](https://www.joinvitrine.com/guides/same-prompt-with-and-without-references)
- Something not working? [Open an issue](https://github.com/alexandroff-h/vitrine-mcp/issues).
