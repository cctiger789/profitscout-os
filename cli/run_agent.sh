#!/bin/bash
# ProfitScout OS - Single Agent Runner
# Usage: ./run_agent.sh <agent> [args...]

set -e

AGENT=$1
shift || true
ARGS="$@"

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STATE_FILE="$BASE_DIR/state/global_state.json"

if [ -z "$AGENT" ]; then
  echo "Usage: ./run_agent.sh <agent_name> [args]"
  echo "Agents: discovery, validation, ranking, blueprint, launch, replication, router, full_cycle"
  exit 1
fi

echo "🤖 Running ProfitScout OS Agent: $AGENT"
echo "Args: $ARGS"

case $AGENT in
  discovery|broad_search|niche_search)
    echo "→ Executing Discovery Engine with constraints: $ARGS"
    # Real: feed prompts + discovery_engine.md to LLM
    ;;
  validate)
    echo "→ Executing Validation Engine"
    ;;
  rank)
    echo "→ Executing Ranking Engine → producing spreadsheet table"
    ;;
  blueprint|"deep_dive")
    echo "→ Executing Blueprint Engine for: $ARGS"
    ;;
  launch)
    echo "→ Executing Launch Engine → 48h sprint + 7d validation"
    ;;
  replicate|scale)
    echo "→ Executing Replication Engine"
    ;;
  router)
    echo "→ Router evaluating intent: $ARGS"
    ;;
  full_cycle)
    exec "$BASE_DIR/cli/run_full_cycle.sh" "$ARGS"
    ;;
  *)
    echo "Unknown agent: $AGENT"
    exit 1
    ;;
esac

echo "✅ Agent $AGENT completed. Update state manually or via LLM handoff."
echo "💡 Tip: After changes, run 'cat $STATE_FILE | jq' to inspect global state."