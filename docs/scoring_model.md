# Scoring Model (Ranking Engine)

## Weighted Scoring Criteria
Each validated opportunity is scored using the following weights:

- **Demand Evidence**: 25%
  - Volume of searches, forum posts, social proof, existing paid demand signals.
- **Monetization Strength**: 20%
  - Proven pricing, existing revenue examples, clear willingness-to-pay.
- **Distribution Fit**: 20%
  - Ease of reaching target audience via organic, paid, community, or content channels available to solo operator.
- **Launch Speed**: 15%
  - Time to MVP and first test signal (lower is better).
- **Simplicity of Delivery**: 10%
  - Low operational burden, high AI leverage, minimal ongoing manual work.
- **Differentiation Angle**: 10%
  - Clear moat or unique positioning vs. existing players (weak competitors, arbitrage, niche angle).

## Scoring Process
1. Review evidence from Validation Engine.
2. Assign 1-10 scores per category.
3. Compute weighted total (max 10.0).
4. Sort descending by Weighted Score.
5. Select top 3 for deep dive / blueprint priority.
6. Output full table with all fields for spreadsheet use.

## Recommendation Logic
- **Pursue**: Weighted Score >= 7.5 and strong evidence across board
- **Test**: 5.5 - 7.4 — good but needs validation sprint
- **Reject**: < 5.5 or missing critical evidence

See Ranking Engine for full output columns and table format.