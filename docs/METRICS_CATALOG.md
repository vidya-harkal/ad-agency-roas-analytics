# Metrics Catalog

Every metric here exists because it answers a specific question for a specific decision-maker from the Problem Statement. No metric is included "because it's standard" — if it doesn't trace back to a decision, it's not in scope for this case study.

## Core Metrics (Raw Facts)

These are calculated once, in the Gold layer, and reused everywhere downstream (dashboard, semantic layer, AI features) — defined a single time so the number never drifts between views.

| Metric | Formula | Question It Answers |
|---|---|---|
| ROAS | Revenue / Spend | For every ₹1 spent, how much revenue comes back? |
| CTR | Clicks / Impressions × 100 | Is the ad creative compelling enough to get clicked? |
| CPC | Spend / Clicks | How much are we paying per click? |
| CPA | Spend / Conversions | How much does each conversion cost? |
| Conversion Rate | Conversions / Clicks × 100 | Of the people who click, how many actually convert? |

## Business Metrics (Derived — these are what decisions actually run on)

| Metric | Formula / Logic | Decision It Serves | Level |
|---|---|---|---|
| ROAS Trend (rolling) | ROAS over trailing 7/30 days, slope direction | Is the client relationship improving or worsening — renew or renegotiate? | Strategic |
| ROAS vs. Target | Actual ROAS − promised/contracted ROAS | Are we hitting what we promised the client? | Strategic |
| Channel ROAS Comparison | ROAS broken out by Google / Meta / LinkedIn | Which channel is dragging the blended number down — reallocate budget? | Tactical |
| Campaign-Level ROAS | ROAS broken out by individual campaign within a channel | Which *specific* campaign is underperforming — pause or scale? | Tactical |
| Channel ROAS Trend | Trend direction per channel, not just blended | Is the decline isolated to one channel (= reallocation fix) or system-wide (= creative/saturation fix)? | Tactical |
| CTR Trend (daily) | Day-over-day CTR direction | Is creative fatigue showing up today — needs refresh? | Operational |
| Conversion Anomaly Flag | Conversions = 0 or outside expected range for the day | Is something actually broken today, not just normal noise? | Operational |
| Daily Pacing | Spend-to-date vs. expected spend-to-date for the period | Are we under/over-pacing budget for the month? | Operational |

## How This Maps to the Three Root-Cause Hypotheses

This is the diagnostic logic the dashboard and the GenAI narrative (Day 6) will need to support:

- **Creative decay** → CTR Trend declining steadily across *all* channels, while audience size / impressions stay flat → refresh creative
- **Audience saturation** → Impressions or reach plateauing/declining despite stable or increased spend, CPC rising → expand targeting or accept lower ROAS as a volume tradeoff
- **Budget misallocation** → Channel ROAS Comparison shows one channel materially below the others, blended ROAS dragged down by spend concentration in the weak channel → reallocate budget

A metric that can't help distinguish between these three explanations isn't earning its place in this catalog.

## What's Explicitly Out of This Catalog

- Lifetime Value (LTV) — not relevant to a 90-day diagnostic window
- Attribution-model comparisons (last-click vs. multi-touch) — real complexity, but a different case study
- Impression share / auction insights — useful for bid strategy, not for this diagnosis

## Next (Day 2)

These metrics get built as a tested dbt Gold-layer model on top of realistic mock data, queried live from Snowflake — no CSV export step.
