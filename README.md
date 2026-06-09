# ProfitScout OS — Business Replication Operating System (v2)

A full-cycle business replication operating system that discovers real online businesses already making money, validates them using evidence-based scoring, reverse-engineers competitors, generates execution-ready blueprints, and launches them using 48-hour sprints and 7-day validation loops. Designed for solo operators using AI, with spreadsheet-ready outputs, multi-agent handoff, and stateful memory.

## Global Concepts

### Global State (Conceptual Memory)
- `current_run_id`
- `operator_constraints` (budget, time, skills, niche)
- `raw_opportunities` (20–30 items)
- `validated_opportunities` (8–12 items)
- `ranked_opportunities` (table)
- `selected_opportunity` (Rank #1–3)
- `launch_status` (not_started / in_progress / validated / killed / scaling)
- `feedback_signals` (traffic, signups, replies, revenue)

The system should:
- Reuse `operator_constraints` across steps.
- Refer back to `ranked_opportunities` when deep-diving.
- Update `launch_status` and `feedback_signals` after validation.
- Use `current_run_id` to conceptually tie outputs together.

## Agents

This repository contains the full multi-agent system definition:

- [Discovery Engine](agents/discovery_engine.md)
- [Validation Engine](agents/validation_engine.md)
- [Ranking Engine](agents/ranking_engine.md)
- [Blueprint Engine](agents/blueprint_engine.md)
- [Launch Engine](agents/launch_engine.md)
- [Replication Engine](agents/replication_engine.md)
- [Router Agent](agents/router_agent.md)

## Usage

See [CLI](cli/README.md) for running agents.

Default prompts in [prompts/](prompts/)

Full documentation in [docs/](docs/)

## Spreadsheet-Specific Outputs

### Opportunity Table (Ranking Engine)
Always output as a Markdown table with these columns:

- Rank  
- Opportunity  
- Model Type  
- Target Buyer  
- Pain Point  
- Demand Proof  
- Monetization Proof  
- Distribution Proof  
- Launch Speed Score  
- Weighted Score  
- Startup Cost  
- Time to MVP  
- Time to First Test  
- Monetization Method  
- First Traffic Source  
- Operational Burden  
- AI Leverage  
- Differentiation Angle  
- First Hustle Move  
- 7-Day Test  
- Recommendation  

### Portfolio Table (Replication Engine)
Output a second table for multi-asset tracking:

- Asset Name  
- Niche  
- Model Type  
- Status (Idea / Launched / Validated / Scaling / Killed)  
- Monthly Revenue (est.)  
- Main Traffic Source  
- Main Monetization  
- Last Validation Date  
- Next Action  

## Default Prompts

### Full Cycle
Run ProfitScout OS in full-cycle mode. Start from discovery, then validate, rank, blueprint the top opportunity, generate the 48-hour launch sprint and 7-day validation plan, and finally propose a replication and scaling roadmap. Output the ranked opportunity table and clearly mark the selected Rank #1 opportunity.

### Spreadsheet Mode
Run Ranking Engine and output the full ProfitScout OS opportunity table as a spreadsheet-ready Markdown table, including all scoring and hustle fields.

### Deep Dive
Deep dive on Rank #[X]. Run Blueprint Engine and generate the full execution blueprint, including MVP scope, tech stack, asset plan, 72-hour build plan, 14-day validation plan, first traffic channel, first $100 plan, and kill criteria.

### Launch
Using the current blueprint, run Launch Engine and produce the 48-hour sprint and 7-day validation sprint, with explicit metrics and kill rules.

### Replicate
Using the latest feedback and launch status, run Replication Engine and generate a scaling plan and replication roadmap into adjacent niches.

## License
MIT — Build, fork, replicate, and profit.

---

*Generated as part of ProfitScout OS initialization.*