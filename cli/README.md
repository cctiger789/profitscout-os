# CLI for ProfitScout OS

## Scripts

### run_full_cycle.sh
Executes the complete ProfitScout OS flow: Discovery → Validation → Ranking → Blueprint (Rank #1) → Launch plan → Replication roadmap.

Usage:
```bash
./run_full_cycle.sh [niche]
```

Example:
```bash
./run_full_cycle.sh "indie saas micro tools"
```

### run_agent.sh
Runs a specific agent by name.

Usage:
```bash
./run_agent.sh <agent_name> [args]
```

Supported agents:
- discovery
- validation
- ranking
- blueprint
- launch
- replication
- router

Example:
```bash
./run_agent.sh discovery "niche: ai content tools"
./run_agent.sh deep_dive 1
```

## Requirements
- Bash
- (Optional) jq for JSON state parsing
- AI agent / LLM access for executing the .md agent definitions (e.g. via Claude, GPT, Grok)

## State
Scripts read/write to ../state/global_state.json and append to run_history/

## Tips
- Always start with full cycle or broad/niche search.
- After ranking, use "deep dive on Rank #1"
- After launch, feed back results using replicate or manual state update.