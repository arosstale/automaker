# OpenClaw + Pi SDK Integration for Automaker v0.14.0rc

## Integration Status

| Component            | Status     | Details                                        |
| -------------------- | ---------- | ---------------------------------------------- |
| **Automaker**        | ✅ Running | http://144.76.30.176:3007                      |
| **Server**           | ✅ Running | http://144.76.30.176:3008                      |
| **OpenClaw Gateway** | ✅ Active  | socket at ~/.local/share/openclaw/gateway.sock |
| **Pi SDK**           | ✅ Ready   | zai/glm-4.7 (Kimi)                             |
| **PostgreSQL**       | ✅ Running | swarm_pg (port 54329)                          |
| **Borg Memory**      | ✅ Ready   | codex-mcp-memory                               |

---

## OpenClaw Gateway Configuration

### Gateway Connection

```
Socket: /home/majinbu/.local/share/openclaw/gateway.sock
```

### Available Models (Pi SDK)

- **Primary**: `zai/glm-4.7` (Kimi - fast, efficient)
- **Complex**: `anthropic/claude-opus-4-5` (highest quality)
- **Quick**: `zai/glm-4.5-air` (flash mode)

---

## Automaker Settings

### Model Selection

Automaker supports multiple AI providers. To use OpenClaw Gateway:

1. Open **Settings** → **AI Provider**
2. Select **Custom/OpenClaw**
3. Set Gateway URL: `unix:///home/majinbu/.local/share/openclaw/gateway.sock`
4. Default Model: `zai/glm-4.7`

### Memory Integration (Borg Memory)

Automaker supports MCP (Model Context Protocol) for long-term memory:

```javascript
// apps/server/src/services/mcp/memory-provider.ts
import { createMCPClient } from '@modelcontextprotocol/sdk';

const memoryClient = await createMCPClient({
  name: 'borg-memory',
  command: 'node',
  args: ['/home/majinbu/pi-mono-workspace/codex-mcp-memory/src/server.js'],
  env: {
    DATABASE_URL: 'postgresql://swarm:swarm@localhost:54329/swarmdb',
  },
});
```

---

## Quick Start Commands

### Access Automaker UI

```
http://144.76.30.176:3007
```

### Start Services

```bash
# Automaker
cd /home/majinbu/pi-mono-workspace/automaker
npm run dev:web    # UI
npm run dev:server # API

# PostgreSQL
docker ps --filter name=swarm_pg

# Check OpenClaw Gateway
openclaw gateway status
```

---

## Architecture

```
┌─────────────────────────────────────────────────────┐
│       PI AGENT — FULL STACK INTEGRATED          │
├─────────────────────────────────────────────────────┤
│                                                     │
│  AUTOMAKER (144.76.30.176:3007)               │
│  ├─ Kanban Board + Feature Tickets                 │
│  ├─ Real-time Terminal + Streaming                 │
│  └─ Git Worktree Isolation                         │
│                                                     │
│  OPENCLOW GATEWAY (Pi SDK)                         │
│  ├─ Kimi / Opus / GLM Models                       │
│  ├─ Claude Agent SDK                               │
│  └─ Tool Execution                                 │
│                                                     │
│  POSTGRESQL + PGVECTOR (Port 54329)               │
│  ├─ memory_create                                 │
│  ├─ memory_search                                 │
│  ├─ BERT Embeddings (384-dim)                      │
│  └─ Semantic Vector Search                         │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## Security Notes

### Sandbox Warning

⚠️ **Automaker AI agents have full file system access.**

### Recommendations

1. **Use Docker for production** - `docker-compose up -d`
2. **Set `ALLOWED_ROOT_DIRECTORY`** to restrict access
3. **Review plans** before implementation
4. **Use Git Worktrees** for isolation

---

## Troubleshooting

### Port Already in Use

```bash
lsof -ti:3007 | xargs kill -9
lsof -ti:3008 | xargs kill -9
```

### OpenClaw Gateway Issues

```bash
openclaw gateway restart
openclaw gateway status
```

### PostgreSQL Connection

```bash
docker exec -it swarm_pg psql -U swarm -d swarmdb
```

---

**Integration Date**: 2026-02-13
**Automaker Version**: v0.14.0rc
**OpenClaw Gateway**: Active
