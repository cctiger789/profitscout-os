# ProfitScout OS API Endpoints (Conceptual)

This is a **conceptual / prompt-driven API**. In practice, agents are invoked via LLM prompts referencing the .md definitions and global state. No traditional REST server is required.

## Core Endpoints (Prompt Commands)

### Discovery
- `POST /discover` or command: `broad search` / `niche search [niche]`
  - Body: `{ "constraints": { "niche": "...", "budget": 500, ... } }`
  - Returns: `raw_opportunities[]` + updates global state

### Validation
- `POST /validate`
  - Requires: `raw_opportunities` in state
  - Returns: `validated_opportunities[]`

### Ranking
- `POST /rank`
  - Requires: `validated_opportunities`
  - Returns: `ranked_opportunities` (Markdown table) + `top_3`

### Blueprint
- `POST /blueprint` or `deep dive on Rank #N`
  - Body: `{ "rank": 1 }` or selected from state
  - Returns: full `blueprint` object

### Launch
- `POST /launch`
  - Requires: `blueprint`
  - Returns: `launch_plan`, updates `launch_status = "in_progress"`

### Replicate / Scale
- `POST /replicate`
  - Requires: `feedback_signals`, `launch_status`
  - Returns: `scaling_plan`, `replication_plan`

## State Endpoints
- `GET /state` → current global_state.json
- `POST /state/update` → merge partial state (used by agents for handoff)
- `GET /history` → list run_history/*.json

## Spreadsheet Export
- `GET /export/ranked` → returns the full Opportunity Table as Markdown/CSV
- `GET /export/portfolio` → returns Portfolio Table

## Implementation Notes
- All "endpoints" are satisfied by feeding the corresponding prompt + agent .md + current state JSON into an LLM (Grok, Claude, GPT, etc.).
- CLI scripts (`run_agent.sh`, `run_full_cycle.sh`) provide the local orchestration layer.
- Future: Could be wrapped in a FastAPI / Flask server that calls LLM internally.

See `/prompts/` for exact prompt templates and `/agents/` for agent logic.