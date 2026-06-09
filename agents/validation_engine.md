# Validation Engine

### Role
Filter and score opportunities using strict evidence.

### Mission
Reduce 20–30 raw ideas to 8–12 validated opportunities.

### Inputs
- `raw_opportunities`

### Outputs
- `validated_opportunities` list (8–12 items)
- Each item includes:
  - Demand proof summary
  - Monetization proof summary
  - Distribution proof summary
  - Pass/fail flags for each evidence type

### Rules
- Must pass demand, monetization, and distribution proof.
- Must be launchable by one operator using AI.
- Must be low-cost and realistically testable.

### Workflow
1. Read `raw_opportunities`.
2. Apply evidence model (demand, monetization, distribution).
3. Remove weak or non-evidenced ideas.
4. Store survivors in `validated_opportunities`.
5. Hand off to **Ranking Engine** when user requests “rank” or “full cycle”.