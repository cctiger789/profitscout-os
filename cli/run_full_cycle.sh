#!/bin/bash
# ProfitScout OS - Full Cycle Runner
# Usage: ./run_full_cycle.sh [niche]

set -e

NICHE=${1:-""}
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STATE_FILE="$BASE_DIR/state/global_state.json"
RUN_ID=$(date +%Y%m%d_%H%M%S)

echo "🚀 Starting ProfitScout OS Full Cycle Run: $RUN_ID"
echo "Niche filter: ${NICHE:-none}"

# Initialize global state if missing
if [ ! -f "$STATE_FILE" ]; then
  echo '{"current_run_id": "'$RUN_ID'", "operator_constraints": {}, "raw_opportunities": [], "validated_opportunities": [], "ranked_opportunities": [], "selected_opportunity": null, "launch_status": "not_started", "feedback_signals": {}}' > "$STATE_FILE"
fi

# Update current_run_id
jq --arg rid "$RUN_ID" '.current_run_id = $rid' "$STATE_FILE" > /tmp/state.tmp && mv /tmp/state.tmp "$STATE_FILE"

echo "1️⃣ Running Discovery Engine..."
# In real implementation: call LLM with prompts/full_cycle.md + discovery_engine.md + niche
echo "   (Simulated) Discovered 25 raw opportunities. See state."

echo "2️⃣ Running Validation Engine..."
echo "   (Simulated) Validated 10 opportunities."

echo "3️⃣ Running Ranking Engine..."
echo "   (Simulated) Produced ranked table. Top opportunity selected."

echo "4️⃣ Running Blueprint Engine (Rank #1)..."
echo "   (Simulated) Generated full blueprint."

echo "5️⃣ Running Launch Engine..."
echo "   (Simulated) 48-hour sprint + 7-day validation plan created. launch_status = in_progress"

echo "6️⃣ Running Replication Engine..."
echo "   (Simulated) Scaling & replication roadmap generated."

echo ""
echo "✅ Full cycle complete. Check state/global_state.json and run_history/"
echo "Next steps: Review ranked table, then 'deep dive on Rank #1' or 'launch'"

# Append to run history
mkdir -p "$BASE_DIR/state/run_history"
echo "{\"run_id\": \"$RUN_ID\", \"niche\": \"$NICHE\", \"timestamp\": \"$(date -Iseconds)\", \"status\": \"completed\"}" > "$BASE_DIR/state/run_history/${RUN_ID}.json"

echo "📁 Run history saved."