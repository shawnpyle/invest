---
description: Research live market indicators and generate a dated DownturnEvaluation.md risk report
---

You are generating a fresh market risk evaluation report for this investment portfolio.

Get today's date with `date +%Y%m%d`. Output file: `report/YYYYMMDD-DownturnEvaluation.md`.

---

## Step 1: Research Current Market Indicators

### 1a. Fetch FRED Economic Indicators via API

Run this bash command to pull live FRED data (Sahm Rule, Unemployment, Yield Curve, 10Y Treasury, CPI):

```bash
(set -a; source .env; set +a; ruby src/fred/fetch_indicators.rb)
```

Record the output — these are the authoritative values for the 5 FRED-sourced indicators below.

### 1b. Fetch Remaining Indicators via WebFetch / WebSearch

Do NOT use old report data — research fresh values for today's date.

| Indicator | Where to Fetch | What to Record |
|-----------|---------------|----------------|
| **CAPE (Shiller PE)** | https://www.multpl.com/shiller-pe | Current ratio value |
| **Buffett Indicator** | https://www.currentmarketvaluation.com/models/buffett-indicator.php | Current % and standard deviations above mean |
| **Forward P/E (S&P 500)** | https://www.currentmarketvaluation.com/models/price-earnings.php | Current forward P/E |
| **VIX** | https://finance.yahoo.com/quote/%5EVIX/ | Current level, 52-week high |
| **Sahm Rule** | Use FRED script output (SAHMREALTIME) | Current reading (trigger = 0.50) |
| **Unemployment Rate** | Use FRED script output (UNRATE) | Latest monthly reading |
| **Yield Curve (10Y-2Y)** | Use FRED script output (T10Y2Y) | Current spread (negative = inverted) |
| **10-Year Treasury Yield** | Use FRED script output (DGS10) | Current yield % |
| **CPI Inflation** | Use FRED script output (CPIAUCSL YoY) | Latest annual rate |
| **Market Breadth** | Search "NYSE advance decline line market breadth [MONTH YEAR]" | A/D line trend vs S&P |
| **Margin Debt** | https://www.currentmarketvaluation.com/models/margin-debt.php | Current level and standard deviations above mean |
| **CNN Fear & Greed** | Search "CNN Fear Greed Index current [MONTH YEAR]" | Current score (0-100) |
| **S&P 500 vs 200-day MA** | Search "S&P 500 200 day moving average [MONTH YEAR]" | SPX price vs 200-day MA value |

If any non-FRED URL is unreachable, use WebSearch with the current month and year to find the value from a reliable financial source.

---

## Step 2: Score the Market Risk (0–100)

Apply this weighted scoring model:

| Category | Weight | Indicators | How to Score |
|----------|--------|-----------|--------------|
| Valuation | 40% | CAPE, Buffett Indicator, Forward P/E, Profit Margins | CAPE >35=90, 30-35=70, 25-30=50, <25=20. Average sub-indicators. |
| Economic | 25% | Yield curve, Sahm Rule, Unemployment trend, CPI | Sahm ≥0.50=100, inverted curve=80, rising unemployment=60, CPI>4%=40, healthy=20. |
| Technical | 20% | Market breadth A/D, VIX, S&P vs 200-day MA | Bearish divergence=80, VIX>25=70, below 200MA=90, all healthy=10. |
| Sentiment | 10% | Margin debt, Fear & Greed | Extreme greed(>75)=80, elevated margin debt(>1.5 SD)=70, balanced=30. |
| Fed/Monetary | 5% | Real rates (10Y yield minus CPI), Fed direction | Real rate >2.5%=80, 1.5-2.5%=50, <1%=20. Hawkish pivot risk adds +15. |

Weighted total: `(Val×0.40) + (Econ×0.25) + (Tech×0.20) + (Sent×0.10) + (Fed×0.05)`

Risk bands: 0-25 LOW | 26-40 MODERATE | 41-60 ELEVATED | 61-75 HIGH | 76-100 EXTREME

---

## Step 3: Write the Evaluation Report

Save to `report/YYYYMMDD-DownturnEvaluation.md`:

```
# Market Downturn Risk Evaluation

**Report Date:** [TODAY]
**Overall Risk Score: [X]/100 — [RISK LEVEL]**
**Prior Score:** [find latest prior *DownturnEvaluation.md with `ls report/*DownturnEvaluation.md | sort -r | sed -n 2p`] — [PRIOR SCORE if found]

---

## Executive Summary

[2-3 sentences: overall risk environment, key driver indicators, key changes since last report, action implication]

---

## Indicator Readings

### Valuation (Weight: 40%)

| Indicator | Current Value | Historical Average | Status |
|-----------|--------------|-------------------|--------|
| CAPE Ratio | [value] | ~16-17 | 🔴/🟡/🟢 |
| Buffett Indicator | [value]% ([X] SDs) | ~100% | 🔴/🟡/🟢 |
| Forward P/E | [value] | ~15.5 (10yr avg ~19) | 🔴/🟡/🟢 |
| Profit Margins | [value or estimated] | ~10% | 🔴/🟡/🟢 |
| **Sub-score** | **[0-100]** | | |

### Economic (Weight: 25%)

| Indicator | Current Value | Trigger Level | Status |
|-----------|--------------|--------------|--------|
| Sahm Rule | [value] | ≥0.50 = recession | 🔴/🟡/🟢 |
| Unemployment | [value]% | Rising trend | 🔴/🟡/🟢 |
| Yield Curve (10Y-2Y) | [value]% | Negative = inverted | 🔴/🟡/🟢 |
| CPI Inflation | [value]% | >4% = Fed risk | 🔴/🟡/🟢 |
| **Sub-score** | **[0-100]** | | |

### Technical (Weight: 20%)

| Indicator | Current Status | Warning Threshold | Status |
|-----------|--------------|------------------|--------|
| VIX | [value] (52-wk high: [X]) | Sustained >25 | 🔴/🟡/🟢 |
| S&P 500 vs 200-day MA | [price] vs [MA] ([+/-X%]) | Break below | 🔴/🟡/🟢 |
| Market Breadth A/D | [diverging/in sync/improving] | Bearish divergence | 🔴/🟡/🟢 |
| **Sub-score** | **[0-100]** | | |

### Sentiment (Weight: 10%)

| Indicator | Current Value | Warning Level | Status |
|-----------|-------------|--------------|--------|
| CNN Fear & Greed | [0-100] | >75 Extreme Greed | 🔴/🟡/🟢 |
| Margin Debt | [SDs above mean] | >1.5 SD | 🔴/🟡/🟢 |
| **Sub-score** | **[0-100]** | | |

### Fed/Monetary (Weight: 5%)

| Indicator | Current Value | Warning Level | Status |
|-----------|-------------|--------------|--------|
| 10Y Treasury Yield | [value]% | | |
| CPI | [value]% | | |
| Real Rate (10Y − CPI) | [value]% | >2.5% = headwind | 🔴/🟡/🟢 |
| Fed Direction | [cutting/holding/hiking/uncertain] | Hawkish pivot | 🔴/🟡/🟢 |
| **Sub-score** | **[0-100]** | | |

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

- [Flag 1]: [current value] vs threshold [threshold]
- [Flag 2]: ...

**Total active flags: [X] of 12 tracked**

---

## 12-Month Market Scenario Probabilities

| Scenario | Probability | S&P 500 Outcome | Key Driver |
|----------|------------|----------------|-----------|
| Bull market continues | [%] | +[X]% | [driver] |
| Moderate correction (−10 to −20%) | [%] | −[X]% | [driver] |
| Bear market (−20%+) | [%] | −[X]% | [driver] |

---

## Key Thresholds to Watch

| Indicator | Current | **Fire Action At** | Meaning |
|-----------|---------|-------------------|---------|
| VIX | [value] | Sustained ≥25 | Correction underway |
| Sahm Rule | [value] | ≥0.50 | Recession started |
| S&P 500 | [price] | Break below 200-day MA ([value]) | Technical breakdown |
| Unemployment | [value]% | ≥[current + 0.5]% | Approaching Sahm trigger |
| CPI | [value]% | Sustained ≥5% | Fed forced to hike |
| 10Y Yield | [value]% | Spikes above 5.5% | Rate shock |
| CAPE | [value] | Crosses 45 | Dot-com extreme |
| VTI | $[price from latest VanguardAccounts CSV] | −5% = $[×0.95] | Reinvestment trigger for /downturn-recommend |

---

## Sources

[List all URLs/searches used with markdown links]
```

---

After writing the file, confirm the output path, state the risk score and level, and note the top 2 active warning flags.
