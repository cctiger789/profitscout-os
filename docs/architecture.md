# ProfitScout OS Architecture

## Overview
ProfitScout OS is a multi-agent business replication operating system. It uses a router to orchestrate specialized agents that handle discovery, validation, ranking, blueprinting, launching, and replication of online business models.

## Core Components
- **Agents**: Modular Markdown-defined agents in `/agents/`
- **State Management**: JSON-based global state in `/state/global_state.json` with run history in `/state/run_history/`
- **Prompts**: Reusable prompt templates in `/prompts/`
- **CLI**: Shell scripts for execution in `/cli/`
- **API Schema**: Hypothetical API definitions in `/api/`

## System Logic (Routing & Handoff)

### Router Agent (Implicit)
Decide which engine to call based on user intent and current state.

- “broad search” / “niche search” → Discovery Engine
- “validate” → Validation Engine (requires raw_opportunities)
- “rank” → Ranking Engine (requires validated_opportunities)
- “deep dive on Rank #X” → Blueprint Engine
- “launch” → Launch Engine (requires blueprint)
- “scale” / “replicate” → Replication Engine (requires feedback_signals)
- “full cycle” → run all engines in order

### Full Cycle Flow
1. Discovery Engine → sets `raw_opportunities`
2. Validation Engine → sets `validated_opportunities`
3. Ranking Engine → sets `ranked_opportunities` + `top_3`
4. Blueprint Engine (Rank #1 by default) → sets `blueprint`
5. Launch Engine → sets `launch_plan`, `launch_status`
6. Replication Engine → sets `scaling_plan`, `replication_plan`

## State Management
Global state persists conceptually across interactions:
- current_run_id
- operator_constraints
- raw_opportunities, validated_opportunities, ranked_opportunities
- selected_opportunity, blueprint, launch_plan
- launch_status, feedback_signals

See `global_state.json` for schema.

## Handoffs
Each agent outputs to state and hands off to the next based on router or explicit user command. All outputs are designed to be human-readable and spreadsheet-compatible.