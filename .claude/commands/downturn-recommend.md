---
description: Generate a DownturnRecommendation.md — cash extraction plan and trade instructions based on current holdings and latest risk evaluation
---

You are generating a tactical downturn recommendation report.

## Step 1: Check Evaluation Freshness

Run:
```
ls report/*DownturnEvaluation.md | sort -r | head -1
```

Extract the date from the filename (format: YYYYMMDD-DownturnEvaluation.md).
Get today's date with `date +%Y%m%d`.

**If the latest evaluation is MORE THAN 7 DAYS OLD, or no evaluation file exists:**
→ **Stop and tell the user:** "The latest DownturnEvaluation is [X] days old. Run `/downturn-eval` first to get a fresh risk assessment, then re-run `/downturn-recommend`."
→ Do NOT proceed to generate a recommendation with stale data.

**If the evaluation is 7 days old or newer:** Continue to Step 2.

---

## Step 2: Load the Evaluation

Read the latest `report/*DownturnEvaluation.md` in full. Extract:
- Overall risk score (X/100)
- Risk level (LOW / MODERATE / ELEVATED / HIGH / EXTREME)
- Active warning flags (list)
- 12-month scenario probabilities (bull %, correction %, bear %)
- Key trigger thresholds table

---

## Step 3: Load Current Holdings

Run `ls src/downloads/*VanguardAccounts.csv | sort -r | head -1` to find the most recent holdings file, then read it. Compute:
- Total shares and value per symbol across all accounts
- Per-account breakdown (shares, value, % of account)
- Total portfolio value
- Each symbol's % of total portfolio
- Current VTI price per share (from Share Price column)

---

## Step 4: Determine Cash Target

Apply this rule from the evaluation risk score:
- Score ≥76 (EXTREME): **25% cash**
- Score 61-75 (HIGH): **20% cash**
- Score 41-60 (ELEVATED): **15% cash**
- Score ≤40 (MODERATE/LOW): **MONITOR ONLY** — state this clearly and do not generate trade instructions

---

## Step 5: Generate the Recommendation Report

Get today's date with `date +%Y%m%d`. Save to `report/YYYYMMDD-DownturnRecommendation.md`.

```
# Downturn Protection & Aggressive Recovery Strategy

**Report Date:** [TODAY]
**Portfolio Value:** $[TOTAL from CSV]
**Risk Score:** [X]/100 — [RISK LEVEL] (from [EVAL FILENAME])
**Strategy:** Extract [X]% to cash before correction, reinvest at VTI −5%, stay aggressive for recovery
**Correction Hedge:** 10-15% S&P 500 decline
**Time Horizon:** Next 6-18 months

---

## Executive Summary

[2-3 sentences: risk score rationale, cash target, key action required. Reference the evaluation's top 2 warning flags.]

**Action Required:** [IMMEDIATE / CONDITIONAL / MONITOR ONLY]

| Parameter | Value |
|-----------|-------|
| Risk Score | [X]/100 ([LEVEL]) |
| Active Warning Flags | [X of 12] |
| Cash Target | [X]% = $[amount] |
| Sell Order | VGT first → VTI if needed |
| Re-entry Trigger | VTI ≤ $[current VTI × 0.95] |
| Re-entry Allocation | 100% cash → VTI |

---

## Current Portfolio

### Holdings by Symbol

| Symbol | Total Shares | Total Value | % Portfolio | Volatility Tier |
|--------|-------------|-------------|-------------|-----------------|
[Row per symbol from CSV — order by value desc. Include beta tier: VGT=HIGH 1.4x, VTI=MODERATE 1.0x, VXUS=MODERATE 0.85x, VMFXX=NONE]
| TOTAL | | $[total] | 100% | |

### Holdings by Account

| Account | Symbol | Shares | Value | % of Account |
|---------|--------|--------|-------|-------------|
[All rows from CSV grouped by account with subtotals]

---

## Downside Scenario Analysis

*Betas in corrections: VGT 1.4x, VTI 1.0x, VXUS 0.85x, VMFXX 0x*

### Without Cash Extraction

| Scenario | [per-symbol losses] | Portfolio Loss | Recovery Needed |
|----------|---------------------|----------------|-----------------|
| S&P −10% | [calc each symbol] | −$[total] (−[%]) | +[%] |
| S&P −15% | [calc each symbol] | −$[total] (−[%]) | +[%] |

### With Cash Extraction

| Scenario | Equity Loss | Cash Preserved | Net Loss | vs. No Action |
|----------|------------|--------------|----------|---------------|
| S&P −10% | −$[calc] | +$[cash] | −$[calc] (−[%]) | +$[diff] better |
| S&P −15% | −$[calc] | +$[cash] | −$[calc] (−[%]) | +$[diff] better |

**Dry powder for dip-buying:** $[cash target]
**Shares to buy at re-entry trigger:** ~$[cash] ÷ $[VTI × 0.95] = [N] VTI shares

---

## Cash Extraction Plan

**Target:** [X]% = $[amount]
**Current VMFXX:** $[from CSV] (preserve)
**Net to raise:** $[amount − VMFXX]

### Sell VGT First (proportional across VGT-holding accounts)

[Identify which accounts hold VGT from CSV. Compute proportional sell.]

| Account | Current VGT Shares | **Sell Shares** | Proceeds | Remaining Shares | Remaining Value |
|---------|--------------------|-----------------|----------|-----------------|----------------|
[rows — round sell shares to whole numbers]
| **TOTAL** | | **[total]** | **$[total]** | | |

### Sell VTI Only If VGT Insufficient

[If VGT total value < cash target, sell proportional VTI from all accounts to make up the difference. Otherwise: "Not required — VGT proceeds cover target."]

### Post-Extraction Portfolio

| Symbol | Shares | Value | % Portfolio |
|--------|--------|-------|-------------|
[Recomputed holdings after sells, with VMFXX as new cash]
| TOTAL | | $[total] | 100% |

---

## Trigger Conditions

### Sell Triggers (from [EVAL FILENAME])

Pull triggers directly from the evaluation's "Key Thresholds to Watch" table:

| Indicator | Today's Level | **Execute Extraction At** | Monitor |
|-----------|--------------|--------------------------|---------|
| VIX | [from eval] | Sustained ≥25 (3+ days) | https://finance.yahoo.com/quote/%5EVIX/ |
| S&P 500 | [from eval] | Closes below 200-day MA ([MA value]) | https://finance.yahoo.com/quote/SPY/ |
| Sahm Rule | [from eval] | ≥0.50 | https://fred.stlouisfed.org/series/SAHMREALTIME |
| [other flags from eval threshold table] | [value] | [threshold] | [monitoring URL] |

**2+ triggers simultaneously → Full extraction immediately**
**1 trigger → 50% extraction, monitor 2 weeks, complete if trigger holds**

### Reinvestment Trigger

**Primary:** VTI closing price ≤ **$[VTI price × 0.95]**
- Current VTI: $[from CSV]
- 5% trigger: $[calc]
- Confirm: 3 consecutive closes at or below trigger before deploying

**Deploy:** 100% of VMFXX cash → VTI
**Shares at trigger:** ~[cash ÷ trigger price] VTI shares

---

## Recovery Positioning

| Symbol | Post-Reinvestment Target | Rationale |
|--------|-------------------------|-----------|
| VTI | ~[%] | Original + new dip-buy shares; broadest recovery capture |
| VGT | ~[%] | Tech leads every post-correction bull (2020, 2022-23) |
[Include VXUS if held: ~[%] | Diversification + dollar hedge; keep through recovery]
| VMFXX | ~0% | Fully deployed |

Do NOT add bonds during recovery — maximize upside capture.

---

## Scenario P&L Analysis

*Probabilities from [EVAL FILENAME]. VGT: 1.4x down, 1.3x up. VXUS: 0.85x down, 0.9x up. VMFXX earns 4.5%/yr.*

| Scenario | Probability | End Value | Return | Notes |
|----------|------------|----------|--------|-------|
| Extract + correction −15% + reinvest at −5% + recover | [from eval] | $[calc] | [%] | +[N] VTI shares at discount |
| Extract + bull +[X]% | [from eval] | $[calc] | [%] | Cash earns 4.5%; misses some VGT upside |
| Hold + correction −15% + recover | [from eval] | $[calc] | [%] | Returns to start |
| Hold + bull +[X]% | [from eval] | $[calc] | [%] | Full equity participation |
| Extract + bear −30% | [from eval] | $[calc] | [%] | Cash limits damage |
| Hold + bear −30% | [from eval] | $[calc] | [%] | Full drawdown |
| **Probability-weighted — Extract** | 100% | $[calc] | **[%]** | |
| **Probability-weighted — Hold** | 100% | $[calc] | **[%]** | |

---

## Account-by-Account Trade Instructions

[One section per account. For accounts with no trades, say "No trades required."]

### Account [NNNNNNNN]
**Sell [N] shares of [SYMBOL]** at ~$[price]
- Estimated proceeds: $[calc]
- Remaining [SYMBOL]: [N] shares = $[value]

---

⚠️ **Tax Warning:** Account types (taxable vs. IRA/Roth) unknown. Before executing:
- Log into Vanguard — identify which accounts are tax-advantaged
- Execute sells inside IRA/Roth accounts FIRST (no capital gains)
- For taxable accounts: check cost basis and holding period
- Consult tax advisor if selling >$50K in taxable account in one year

---

## Monitoring Checklist

Weekly (every Monday):
- [ ] VTI price vs. $[trigger] — https://finance.yahoo.com/quote/VTI
- [ ] VIX vs. 25 — https://finance.yahoo.com/quote/%5EVIX/
- [ ] Sahm Rule vs. 0.50 — https://fred.stlouisfed.org/series/SAHMREALTIME
- [ ] [top flag from eval] vs. [threshold]

Monthly:
- [ ] Re-run `/downturn-eval` for fresh risk score
- [ ] Re-run `/downturn-recommend` to refresh trade plan with updated holdings
- [ ] Verify portfolio drift < ±5% from targets

---

## Source Reports

- **Evaluation:** [EVAL FILENAME]
- **Holdings:** [CSV FILENAME]

Run `/downturn-eval` monthly or after any trigger fires. Run `/downturn-recommend` after eval update or after executing trades.
```

---

After writing the file, confirm the output path and provide a 3-bullet summary of the most critical actions from the recommendation.
