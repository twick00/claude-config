# claude-config

Personal Claude Code configuration. Clone and bootstrap to set up.

## Quick Start

```bash
curl -fsSL https://raw.githubusercontent.com/<user>/claude-config/main/bootstrap.sh | bash
```

## Structure

- `bootstrap.sh` — Clones/updates this repo and symlinks config into `~/.claude/`
- `config.json` — MCP server configuration (symlinked to `~/.claude/config.json`)
- `skills/` — Skill definitions (symlinked into `~/.claude/skills/`)

## Adding an MCP Server

Edit `config.json`:

```json
{
  "mcpServers": {
    "server-name": {
      "command": "npx",
      "args": ["-y", "@some/mcp-server"]
    }
  }
}
```

## Adding a Skill

Create a new directory under `skills/` with a `SKILL.md` file:

```
skills/my-skill/SKILL.md
```
