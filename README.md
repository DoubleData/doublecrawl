# DoubleCrawl plugins

[DoubleCrawl](https://doublecrawl.com) for AI agents: read public web pages by URL, including pages a plain fetch
can't open. One repository, one plugin ([what it does](plugins/doublecrawl/README.md)), three packages.

## Install

**Claude Code**

```
/plugin marketplace add doubledata/doublecrawl
/plugin install doublecrawl@doublecrawl
```

Then run `/mcp`, pick `doublecrawl` and sign in: DoubleCrawl opens in the browser, where you choose the workspace and
the agent's monthly budget.

**Gemini CLI**

```
gemini extensions install https://github.com/DoubleData/doublecrawl
```

The extension adds the MCP tools. The skill and the commands are in the Claude Code and Cursor packages.

**Cursor**: the plugin is in `plugins/doublecrawl` (`.cursor-plugin/plugin.json`).

**Any other MCP client**: connect to `https://mcp.doublecrawl.com/mcp` (Streamable HTTP, OAuth).
[Guides for each client](https://doublecrawl.com/#integrations).

## Development

- `scripts/check.sh` checks that the manifests agree (version, MCP address) and validates the Claude plugin. Raise the
  version in all three manifests together.
- To try another MCP server, change `url` in `plugins/doublecrawl/.mcp.json` locally and run
  `claude --plugin-dir plugins/doublecrawl`. The address is fixed because the Claude directory accepts only a plain
  https URL.

MIT licensed.
