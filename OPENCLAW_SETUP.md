# Automaker Setup for OpenClaw

## Quick Start

### 1. Prerequisites

```bash
# Node.js 22+ (already fixed to support v24+)
node --version  # v24.13.0 ✓

# Claude Code CLI (for authentication)
npm install -g @anthropic-ai/claude-code
claude login

# Docker (optional, for isolation)
docker --version
```

### 2. Install & Run

#### Option A: Web Mode (Recommended for VPS)

```bash
cd /home/majinbu/pi-mono-workspace/automaker

# Build packages
npm run build:packages

# Run UI + Server
npm run dev:web      # UI at http://localhost:3007
npm run dev:server   # API at http://localhost:3008
```

#### Option B: Full Mode (Interactive)

```bash
# Interactive launcher
./start-automaker.sh

# Or direct modes
npm run dev:electron       # Desktop app
npm run dev:web           # Web browser
npm run dev:full          # Both UI + Server
```

#### Option C: Docker (Isolated, Production)

```bash
# Build and start containers
docker-compose up -d

# UI at http://localhost:3007
# API at http://localhost:3008
```

### 3. Access

- **Web UI**: http://144.76.30.176:3007 (your VPS IP)
- **API**: http://144.76.30.176:3008
- **WebSocket**: ws://144.76.30.176:3008/api/events

### 4. API Key

On first run, an API key is generated for web mode authentication:

```
f0dfd55a-6a77-4dbf-bb14-c4d9ed31fe19
```

Set `AUTOMAKER_API_KEY` env var to use a fixed key, or `AUTOMAKER_AUTO_LOGIN=true` to skip login.

## OpenClaw Integration

### MCP Memory Integration

Automaker supports MCP (Model Context Protocol) for long-term memory. Combine with your pgvector setup:

```toml
# codex-config.toml
[mcp_servers.memory]
command = "node"
args = ["/home/majinbu/pi-mono-workspace/codex-mcp-memory/src/server.js"]

[mcp_servers.memory.env]
DATABASE_URL = "postgresql://user:password@localhost:5432/automaker_memory"
NODE_ENV = "production"
```

### Project Directory

Automaker will access projects from:

- Docker: `/workspace` (mounted from `/home/majinbu/pi-mono-workspace`)
- Direct: Current working directory

### Claude Code CLI

Automaker auto-detects your Claude Code CLI credentials from `~/.claude/`.

## Security Notes

- **Sandbox Warning**: Automaker AI agents have full file system access
- **Docker Isolation**: Recommended for production (use `docker-compose up`)
- **Git Worktrees**: Each feature runs in an isolated worktree (protects main branch)
- **ALLOWED_ROOT_DIRECTORY**: Restrict access to specific directories

## Bugs Fixed

### Bug #1: Node.js v24+ Compatibility

- **Issue**: Engine locked to `>=22.0.0 <23.0.0`
- **Fix**: Changed to `>=22.0.0` (supports v24.13.0)
- **Files**: All `package.json` files

## Troubleshooting

### Port Already in Use

```bash
# Kill process on port 3007 or 3008
lsof -ti:3007 | xargs kill -9
lsof -ti:3008 | xargs kill -9
```

### Claude Auth Issues

```bash
# Re-authenticate Claude CLI
claude logout
claude login

# Check credentials
ls ~/.claude/
```

### Docker Build Fails

```bash
# Rebuild without cache
docker-compose build --no-cache

# Check logs
docker-compose logs -f
```

## Dashboard Features

- **Kanban Board**: Drag-and-drop feature management
- **AI Agents**: Auto-assign agents to implement features
- **Real-time Streaming**: Watch agents work live
- **Git Worktrees**: Isolated development environments
- **Multi-Model Support**: Claude Opus, Sonnet, Haiku
- **Planning Modes**: Skip, Lite, Spec, Full
- **Terminal**: Integrated with tabs and splits
- **Graph View**: Visualize feature dependencies

## License Notes

The Automaker license has restrictions:

- ✅ Build ANY product (commercial or free)
- ✅ Internal use in your organization
- ❌ Cannot resell Automaker itself
- ❌ Cannot host as SaaS for others
- ❌ Cannot monetize modified versions

Your custom dashboard is recommended to avoid license restrictions!
