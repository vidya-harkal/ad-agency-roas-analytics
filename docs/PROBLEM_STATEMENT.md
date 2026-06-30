# Problem Statement

## The Business Context

A mid-size digital advertising agency manages ₹5Cr/month in ad spend across 3 clients, running campaigns on Google Ads, Meta Ads, and LinkedIn Ads.

One client's campaign ROAS dropped 20% — revenue fell from ₹2.5Cr to ₹2.0Cr against roughly stable spend. The agency doesn't know why, and three explanations are equally plausible going in:

1. **Creative decay** — the same ads have been running long enough that audiences are fatigued
2. **Audience saturation** — the addressable high-intent audience has been exhausted, so the channel is now serving lower-quality impressions
3. **Budget misallocation** — spend is concentrated in the wrong channel or campaign relative to where returns are actually highest

Each explanation implies a different fix (refresh creative vs. expand targeting vs. reallocate budget), and guessing wrong wastes both money and the client relationship.

## In Two Sentences

The agency's client ROAS dropped 20%. We need to diagnose why — creative fatigue, audience saturation, or budget misallocation — using data, then recommend whether to pause, optimize, or reallocate.

## Reverse-Engineering the Decision

Before building anything, we work backward from who actually has to act on this.

| Level | Decision Maker | Question They're Answering | Frequency | Financial Stakes |
|---|---|---|---|---|
| **Strategic** | Account Manager + Finance | "Should we renew this client's contract, and at what terms?" | Monthly | ~₹1Cr annual |
| **Tactical** | Campaign Manager | "Should we pause this campaign, scale it, or shift budget to another channel?" | Weekly | ~₹20L per campaign |
| **Operational** | Team Lead | "Which campaigns need attention today — creative refresh, pacing issue, anomaly?" | Daily | Pacing / creative spend |

This matters because a single dashboard with every metric on it serves none of these three people well. The Account Manager doesn't want daily CTR noise; the Team Lead can't act on a monthly blended ROAS number. The output of this case study has to be structured around these three decisions, not around "here are all the metrics we could calculate."

## What "Solved" Looks Like

By the end of this case study, each decision-maker should be able to look at their relevant view and get a direct, defensible answer:

- **Strategic:** Is overall ROAS trending toward or away from the promised target — recommend renew / renegotiate / exit
- **Tactical:** Which channel and which specific campaign is dragging the blended number down — recommend pause / scale / reallocate
- **Operational:** Is today's anomaly a real problem (zero conversions, CTR collapse) or normal noise — recommend investigate / monitor

## What We're Explicitly Not Solving Here

- Not building a forecasting model (that's a "what will happen" question; this is a "what is happening and why" question)
- Not building creative-level A/B test infrastructure
- Not optimizing bidding algorithms — diagnosis and recommendation only, not automated action

## Data

Realistic mock data — 90 days (Jan–Mar 2024), 3 clients (e-commerce, fintech, B2B SaaS), 3 channels (Google, Meta, LinkedIn), built on real ad-industry benchmark ranges rather than random numbers, with deliberate patterns: weekend dips, creative fatigue decay over time, and at least one genuine anomaly to detect.
