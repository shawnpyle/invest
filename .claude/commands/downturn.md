---
description: Research current market conditions, generate DownturnEvaluation + DownturnRecommendation reports
---

You are generating two reports for this investment portfolio:
1. `report/YYYYMMDD-DownturnEvaluation.md` — fresh market risk assessment from live data
2. `report/YYYYMMDD-DownturnRecommendation.md` — tactical cash extraction plan based on that assessment

Get today's date first with `date +%Y%m%d`. Use it for both output filenames.

---

## Step 1: Research Current Market Indicators

Fetch current values for each indicator below. Use WebSearch and WebFetch to get live readings. Do NOT use old report data — research fresh values for today's date.

| Indicator | Where to Fetch | What to Record |
|-----------|---------------|----------------|
| **CAPE (Shiller PE)** | https://www.multpl.com/shiller-pe | Current ratio value |
| **Buffett Indicator** | https://www.currentmarketvaluation.com/models/buffett-indicator.php | Current % and standard deviations above mean |
| **Forward P/E (S&P 500)** | https://www.currentmarketvaluation.com/models/price-earnings.php | Current forward P/E |
| **VIX** | https://finance.yahoo.com/quote/%5EVIX/ | Current level, recent spike highs |
| **Sahm Rule** | https://fred.stlouisfed.org/series/SAHMREALTIME | Current reading (trigger = 0.50) |
| **Unemployment Rate** | https://fred.stlouisfed.org/series/UNRATE | Latest monthly reading |
| **Yield Curve (10Y-2Y)** | https://fred.stlouisfed.org/series/T10Y2Y | Current spread (negative = inverted) |
| **Market Breadth** | https://www.marketinout.com/chart/market.php?breadth=advance-decline-line | A/D line trend vs S&P (converging, diverging, or in sync) |
| **Margin Debt** | https://www.currentmarketvaluation.com/models/margin-debt.php | Current level and standard deviations above mean |
| **CNN Fear & Greed** | https://www.cnn.com/markets/fear-and-greed | Current score (0-100) |
| **10-Year Treasury Yield** | https://fred.stlouisfed.org/series/DGS10 | Current yield % |
| **S&P 500 vs 200-day MA** | https://finance.yahoo.com/quote/SPY/ | Is SPY above or below its 200-day moving average? |

If any URL is unreachable, use WebSearch to find the current value from a reliable financial source.

---

## Step 2: Score the Market Risk (0–100)

Apply the same weighted scoring model as the prior evaluation:

| Category | Weight | Indicators | How to Score |
|----------|--------|-----------|--------------|
| Valuation | 40% | CAPE, Buffett Indicator, Forward P/E, Profit Margins | Score 0-100: >35 CAPE=90, 30-35=70, 25-30=50, <25=20. Average sub-indicators. |
| Economic | 25% | Yield curve, Sahm Rule, Unemployment trend | Score 0-100: Sahm ≥0.50=100, inverted curve=80, rising unemployment=60, healthy=20. |
| Technical | 20% | Market breadth A/D, VIX, S&P vs 200-day MA | Score 0-100: bearish divergence=80, VIX>25=70, below 200MA=90, all healthy=10. |
| Sentiment | 10% | Margin debt, Fear & Greed, Put/Call | Score 0-100: extreme greed(>75)=80, elevated margin debt=60, balanced=30. |
| Fed/Monetary | 5% | Real rates (10Y yield minus CPI), Fed direction | Score 0-100: real rate>2.5%=80, 1.5-2.5%=50, <1%=20. |

Compute weighted total: `(Val×0.40) + (Econ×0.25) + (Tech×0.20) + (Sent×0.10) + (Fed×0.05)`

Risk bands:
- 0-25: LOW
- 26-40: MODERATE
- 41-60: ELEVATED
- 61-75: HIGH
- 76-100: EXTREME

---

## Step 3: Write the Evaluation Report

Save to `report/YYYYMMDD-DownturnEvaluation.md`:

```
# Market Downturn Risk Evaluation

**Report Date:** [TODAY]
**Overall Risk Score: [X]/100 — [RISK LEVEL]**

---

## Executive Summary

[2-3 sentences: overall risk environment, key driver indicators, action implication]

---

## Indicator Readings

### Valuation (Weight: 40%)

| Indicator | Current Value | Historical Average | Status |
|-----------|--------------|-------------------|--------|
| CAPE Ratio | [value] | ~16-17 | 🔴/🟡/🟢 |
| Buffett Indicator | [value]% | ~100% | 🔴/🟡/🟢 |
| Forward P/E | [value] | ~15.5 | 🔴/🟡/🟢 |
| Sub-score | [0-100] | | |

### Economic (Weight: 25%)

| Indicator | Current Value | Trigger Level | Status |
|-----------|--------------|--------------|--------|
| Sahm Rule | [value] | 0.50 | 🔴/🟡/🟢 |
| Unemployment | [value]% | Rising trend? | 🔴/🟡/🟢 |
| Yield Curve (10Y-2Y) | [value]% | Negative = inverted | 🔴/🟡/🟢 |
| Sub-score | [0-100] | | |

### Technical (Weight: 20%)

| Indicator | Current Status | Warning Threshold | Status |
|-----------|--------------|------------------|--------|
| VIX | [value] | Sustained >25 | 🔴/🟡/🟢 |
| S&P 500 vs 200-day MA | [above/below] | Break below | 🔴/🟡/🟢 |
| Market Breadth A/D | [diverging/in sync] | Bearish divergence | 🔴/🟡/🟢 |
| Sub-score | [0-100] | | |

### Sentiment (Weight: 10%)

| Indicator | Current Value | Warning Level | Status |
|-----------|-------------|--------------|--------|
| CNN Fear & Greed | [0-100] | >75 Extreme Greed | 🔴/🟡/🟢 |
| Margin Debt | [SDs above mean] | >1.5 SD | 🔴/🟡/🟢 |
| Sub-score | [0-100] | | |

### Fed/Monetary (Weight: 5%)

| Indicator | Current Value | Warning Level | Status |
|-----------|-------------|--------------|--------|
| 10Y Treasury Yield | [value]% | | |
| Real Rate (10Y - CPI) | [value]% | >2.5% = headwind | 🔴/🟡/🟢 |
| Sub-score | [0-100] | | |

---

## Risk Score Summary

| Category | Weight | Sub-score | Weighted Score |
|----------|--------|----------|----------------|
| Valuation | 40% | [X]/100 | [X×0.40] |
| Economic | 25% | [X]/100 | [X×0.25] |
| Technical | 20% | [X]/100 | [X×0.20] |
| Sentiment | 10% | [X]/100 | [X×0.10] |
| Fed/Monetary | 5% | [X]/100 | [X×0.05] |
| **TOTAL** | 100% | | **[X]/100** |

**Risk Level: [LOW / MODERATE / ELEVATED / HIGH / EXTREME]**

---

## Active Warning Flags

List each indicator currently above its warning threshold:
- [Flag 1]: [current value] vs [threshold]
- [Flag 2]: ...

**Total active flags: [X] of 12 tracked**

---

## 12-Month Market Scenario Probabilities

Based on current indicators:

| Scenario | Probability | S&P 500 Outcome |
|----------|------------|----------------|
| Bull market continues | [%] | +[X]% |
| Moderate correction (-10 to -20%) | [%] | -[X]% |
| Bear market (-20%+) | [%] | -[X]% |

---

## Key Thresholds to Watch

| Indicator | Current | Fire at | Meaning |
|-----------|---------|---------|---------|
| VIX | [value] | ≥25 sustained | Correction underway |
| Sahm Rule | [value] | ≥0.50 | Recession started |
| S&P 500 | [price] | Break below 200-day MA | Technical breakdown |
| Unemployment | [value]% | ≥[X+0.5]% | Sahm Rule approaching |
| [other indicator] | [value] | [threshold] | [meaning] |
```

---

## Step 4: Load Current Holdings

Run `ls src/downloads/*VanguardAccounts.csv | sort -r | head -1` to find the most recent holdings file, then read it. Compute:
- Total shares and value per symbol across all accounts
- Per-account breakdown (shares, value, % of account)
- Total portfolio value
- Each symbol's % of total portfolio
- Current VTI price per share (from Share Price column)

---

## Step 5: Generate the Recommendation Report

Use the DownturnEvaluation just written. Save to `report/YYYYMMDD-DownturnRecommendation.md`.

**Cash target rule** (from evaluation risk score):
- Score ≥76 (EXTREME): **25% cash**
- Score 61-75 (HIGH): **20% cash**
- Score 41-60 (ELEVATED): **15% cash**
- Score ≤40 (MODERATE/LOW): **MONITOR ONLY — no extraction needed**

---

## Recommendation Report Template

```
# Downturn Protection & Aggressive Recovery Strategy

**Report Date:** [TODAY]
**Portfolio Value:** $[TOTAL from CSV]
**Risk Score:** [X]/100 — [RISK LEVEL] (from YYYYMMDD-DownturnEvaluation.md)
**Strategy:** Extract [X]% to cash before correction, reinvest at -5% S&P, stay aggressive for recovery
**Correction Hedge:** 10-15% S&P 500 decline
**Time Horizon:** Next 6-18 months

---

## Executive Summary

[2-3 sentences: risk score rationale, cash target, key action required]

**Action Required:** [IMMEDIATE / CONDITIONAL / MONITOR ONLY]

| Parameter | Value |
|-----------|-------|
| Risk Score | [X]/100 ([LEVEL]) |
| Active Warning Flags | [X of 12] |
| Cash Target | [X]% = $[amount] |
| Sell Order | VGT first → VTI if needed |
| Re-entry Trigger | VTI ≤ $[current VTI × 0.95] |
| Re-entry Allocation | 100% back into VTI |

---

## Current Portfolio

### Holdings by Symbol

| Symbol | Total Shares | Total Value | % Portfolio | Volatility Tier |
|--------|-------------|-------------|-------------|-----------------|
| VGT | [CSV] | $[calc] | [%] | HIGH (beta ~1.4x) — sell first |
| VTI | [CSV] | $[calc] | [%] | MODERATE (beta ~1.0x) |
| VMFXX | [CSV] | $[calc] | [%] | NONE (preserve) |
| TOTAL | | $[total] | 100% | |

### Holdings by Account

| Account | Symbol | Shares | Value | % of Account |
|---------|--------|--------|-------|-------------|
[rows from CSV]

---

## Downside Scenario Analysis

*VGT modeled at 1.4x market beta in corrections*

### Without Cash Extraction

| Scenario | VTI Loss | VGT Loss | Portfolio Loss | Recovery Needed |
|----------|----------|----------|----------------|-----------------|
| S&P -10% | -10% (-$[calc]) | -14% (-$[calc]) | -$[calc] (-[%]) | +[%] |
| S&P -15% | -15% (-$[calc]) | -21% (-$[calc]) | -$[calc] (-[%]) | +[%] |

### With Cash Extraction

| Scenario | Equity Loss | Cash Preserved | Net Loss | vs. No Action |
|----------|------------|--------------|----------|---------------|
| S&P -10% | -$[calc] | +$[cash] | -$[calc] (-[%]) | +$[diff] better |
| S&P -15% | -$[calc] | +$[cash] | -$[calc] (-[%]) | +$[diff] better |

**Dry powder for dip-buying:** $[cash target]

---

## Cash Extraction Plan

**Target cash:** [X]% = $[amount]
**Current VMFXX:** $[from CSV] (preserve)
**Net to raise:** $[amount - existing VMFXX]

### Sell VGT First (proportional across VGT-holding accounts)

| Account | Current VGT Shares | Sell Shares | Proceeds | Remaining VGT |
|---------|--------------------|-------------|----------|---------------|
| 70219057 | [CSV] | [calc] | $[calc] | [calc] |
| 39939792 | [CSV] | [calc] | $[calc] | [calc] |
| TOTAL | | [calc] | $[calc] | |

### Sell VTI Only If VGT Proceeds Insufficient

[Include or mark "Not Required" based on whether VGT covers the target]

### Post-Extraction Portfolio

| Symbol | Value | % Portfolio |
|--------|-------|-------------|
| VTI | $[calc] | [%] |
| VGT | $[calc] | [%] |
| VMFXX | $[calc] | [%] |
| TOTAL | $[total] | 100% |

---

## Trigger Conditions

### Sell Triggers (from today's DownturnEvaluation)

| Indicator | Today's Level | Execute Extraction At | Monitor |
|-----------|--------------|----------------------|---------|
| VIX | [from eval] | Sustained ≥25 (3+ days) | https://finance.yahoo.com/quote/%5EVIX/ |
| S&P 500 | [price] | Closes below 200-day MA | https://finance.yahoo.com/quote/SPY/ |
| Sahm Rule | [from eval] | ≥0.50 | https://fred.stlouisfed.org/series/SAHMREALTIME |
| Market Breadth | [from eval] | New Lows > New Highs 5+ days | https://www.barchart.com/stocks/highs-lows |
| [other flag from eval] | [value] | [threshold] | [URL] |

**2+ triggers simultaneously → Full extraction immediately**
**1 trigger → 50% extraction, monitor 2 weeks**

### Reinvestment Trigger

**Primary:** VTI closing price ≤ **$[VTI price × 0.95]**
- Current VTI: $[from CSV]
- 5% trigger: $[calc]
- Confirm: 3 consecutive closes at or below trigger before deploying

**Deploy:** 100% of VMFXX cash → VTI (broadest recovery vehicle)
**Shares to buy at trigger:** ~[cash / trigger price] VTI shares

---

## Recovery Positioning

| Symbol | Post-Reinvestment Target | Rationale |
|--------|-------------------------|-----------|
| VTI | ~[%] | Original shares + new dip-buy shares; broadest recovery |
| VGT | ~[%] | Tech leads every post-correction recovery |
| VMFXX | ~0% | Fully deployed |

Do NOT add bonds or international during recovery — maximize upside capture.

---

## Scenario P&L Analysis

*Probabilities from today's DownturnEvaluation. VGT: 1.4x beta down, 1.3x up. VMFXX earns 4.5%/yr.*

| Scenario | Probability | End Value | Return | Notes |
|----------|------------|----------|--------|-------|
| Extract + correction −15% + recover | [%] | $[calc] | [%] | +[N] VTI shares at discount |
| Extract + bull +[X]% | [%] | $[calc] | [%] | Cash earns 4.5%, opportunity cost |
| Hold + correction −15% + recover | [%] | $[calc] | [%] | Returns to start |
| Hold + bull +[X]% | [%] | $[calc] | [%] | Full equity participation |
| Extract + bear −30% | [%] | $[calc] | [%] | Cash limits damage |
| Hold + bear −30% | [%] | $[calc] | [%] | Full drawdown |
| **Probability-weighted (Extract)** | 100% | $[calc] | **[%]** | |
| **Probability-weighted (Hold)** | 100% | $[calc] | **[%]** | |

---

## Account-by-Account Trade Instructions

### Account 70219057
[Specific sell: X shares VGT, estimated proceeds, remaining holdings]

### Account 31955364
[No trades / or VTI sell if needed]

### Account 39939792
[Specific sell: X shares VGT, estimated proceeds, remaining holdings]

### Account 85112268
[No trades / or VTI sell if needed]

---

⚠️ **Tax Warning:** Account types unknown. Before executing:
- Identify which accounts are IRA/Roth vs. taxable (log into Vanguard)
- Sell inside tax-advantaged accounts FIRST
- For taxable: check cost basis and holding period before selling
- Consult tax advisor if selling >$50K in taxable account in one year

---

## Monitoring Checklist

Weekly (every Monday):
- [ ] VTI price vs. $[trigger] — https://finance.yahoo.com/quote/VTI
- [ ] VIX vs. 25 — https://finance.yahoo.com/quote/%5EVIX/
- [ ] Sahm Rule vs. 0.50 — https://fred.stlouisfed.org/series/SAHMREALTIME
- [ ] [key flag from eval] vs. [threshold]

Monthly:
- [ ] Re-run `/downturn` for fresh evaluation + updated recommendation
- [ ] Verify portfolio drift < ±5% from targets

---

## Source Reports

- **Evaluation:** report/YYYYMMDD-DownturnEvaluation.md
- **Holdings:** src/downloads/VanguardAccounts.csv

Run `/downturn` again after: market moves ±10%, any trigger fires, or monthly refresh.
```

---

After both files are written, confirm both output paths and provide a 3-bullet summary of the most critical actions from the recommendation.
