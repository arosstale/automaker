# CLAUDE.md - OpenClaw + Pi SDK Integration

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Automaker is an autonomous AI development studio built as an npm workspace monorepo. It provides a Kanban-based workflow where AI agents implement features in isolated git worktrees.

## OpenClaw + Pi SDK Integration

### AI Provider Configuration

Automaker is integrated with **OpenClaw** (Pi Agent Gateway) for AI agent operations.

**Gateway URL**: `/home/majinbu/.local/share/openclaw/gateway.sock` (Unix socket)
**Default Model**: `zai/glm-4.7` (Kimi)
**Fallback Models**:

- `anthropic/claude-opus-4-5`
- `zai/glm-4.5-air` (flash)

### Memory Policy (Borg Memory)

Automaker uses **PostgreSQL + pgvector** for long-term AI memory via MCP protocol.

**Database**: `postgresql://swarm:swarm@localhost:54329/swarmdb`
**MCP Server**: `/home/majinbu/pi-mono-workspace/codex-mcp-memory/src/server.js`

### Memory Usage Rules

#### When to Use `memory_create`

- Store important project decisions
- Persist architecture patterns
- Save API configurations
- Record debugging findings
- Cache reusable code snippets

#### When to Use `memory_search`

- Retrieve past project decisions
- Find similar patterns/fixes
- Search configuration history
- Look up debugging notes

#### Memory Format

```json
{
  "type": "decision|pattern|config|debug|snippet",
  "project": "automaker|openclaw|trading|other",
  "tags": ["tag1", "tag2"],
  "content": "Full content here..."
}
```

## Common Commands

```bash
# Development
npm run dev                 # Interactive launcher (choose web or electron)
npm run dev:web             # Web browser mode (localhost:3007)
npm run dev:electron        # Desktop app mode
npm run dev:electron:debug  # Desktop with DevTools open

# Building
npm run build               # Build web application
npm run build:packages      # Build all shared packages (required before other builds)
npm run build:electron      # Build desktop app for current platform
npm run build:server        # Build server only

# Testing
npm run test                # E2E tests (Playwright, headless)
npm run test:headed         # E2E tests with browser visible
npm run test:server         # Server unit tests (Vitest)
npm run test:packages       # All shared package tests
npm run test:all            # All tests (packages + server)

# Single test file
npm run test:server -- tests/unit/specific.test.ts

# Linting and formatting
npm run lint                # ESLint
npm run format              # Prettier write
npm run format:check        # Prettier check
```

## Architecture

### Monorepo Structure

```
automaker/
├── apps/
│   ├── ui/           # React + Vite + Electron frontend (port 3007)
│   └── server/       # Express + WebSocket backend (port 3008)
└── libs/             # Shared packages (@automaker/*)
    ├── types/        # Core TypeScript definitions (no dependencies)
    ├── utils/        # Logging, errors, image processing, context loading
    ├── prompts/      # AI prompt templates
    ├── platform/     # Path management, security, process spawning
    ├── model-resolver/    # Claude model alias resolution
    ├── dependency-resolver/  # Feature dependency ordering
    └── git-utils/    # Git operations & worktree management
```

### Package Dependency Chain

Packages can only depend on packages above them:

```
@automaker/types (no dependencies)
    ↓
@automaker/utils, @automaker/prompts, @automaker/platform, @automaker/model-resolver, @automaker/dependency-resolver
    ↓
@automaker/git-utils
    ↓
@automaker/server, @automaker/ui
```

### Key Technologies

- **Frontend**: React 19, Vite 7, Electron 39, TanStack Router, Zustand 5, Tailwind CSS 4
- **Backend**: Express 5, WebSocket (ws), OpenClaw Gateway, node-pty
- **Testing**: Playwright (E2E), Vitest (unit)
- **Memory**: PostgreSQL + pgvector (MCP protocol)

### OpenClaw Integration

Automaker connects to OpenClaw Gateway for:

- Claude Agent SDK (via MCP protocol)
- Code generation and analysis
- Test generation
- Documentation

### Server Architecture
