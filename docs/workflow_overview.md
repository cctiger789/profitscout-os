# Workflow Overview

## Agent Execution Order (Typical)

### 1. Discovery Phase
- Input: niche / constraints (optional)
- Output: 20-30 raw_opportunities with proof notes and URLs
- Tools: Web search, marketplace scraping (Gumroad, Etsy, AppSumo, ProductHunt, Reddit, etc.)

### 2. Validation Phase
- Input: raw_opportunities
- Output: 8-12 validated_opportunities with pass/fail evidence flags
- Strict filtering using Evidence Model

### 3. Ranking Phase
- Input: validated_opportunities
- Output: Full ranked Markdown table + top_3
- Weighted scoring per Scoring Model
- Spreadsheet-ready output

### 4. Blueprint Phase (for selected Rank #1 or specified)
- Input: selected_opportunity
- Output: Complete blueprint (MVP, tech, assets, 72h plan, prompts, kill criteria)
- Competitor autopsy + reverse engineering

### 5. Launch Phase
- Input: blueprint
- Output: 48-hour sprint (4h blocks), 7-day validation plan, metrics, kill rules
- Sets launch_status = in_progress
- Emphasizes traffic before polish + community channels

### 6. Replication Phase
- Input: feedback_signals + launch_status
- Output: scaling_plan, replication_plan, adjacent niches, portfolio table
- Only if positive signals; otherwise suggest next from ranked list

## State Transitions
- not_started → in_progress (Launch) → validated / killed / scaling (Replication)
- feedback_signals updated after each validation loop

## Multi-Run Memory
Use `current_run_id` and `/state/run_history/` to track multiple experiments.
Global state reused across prompts for continuity.

See individual agent .md files and docs/architecture.md for details.