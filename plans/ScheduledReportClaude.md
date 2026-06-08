# Scheduled Asset Snapshot Report — Zero-Friction Design

## Context

User wants a periodic report (daily/weekly/monthly) summarizing all investment accounts, net worth snapshot, large changes, and market-condition recommendations. Output: `/report/snapshots/YYYYMMDD-AssetSnapshot.md`. Constraint: **zero user friction** — Claude fetches all data, user runs one command.

---

## Key Insight: We Already Have Share Counts

`src/VanguardAccounts.csv` already contains holdings (shares per symbol per account). This means:
- **No Vanguard login required** — just fetch current ETF prices × known shares = current value
- Reduces the hardest part (Vanguard auth) to a free API call

This changes the architecture significantly.

---

## Data Sources: What Exists vs What Claude Fetches

| Account | Data Needed | Method | Auth Required |
|---------|-------------|--------|---------------|
| Vanguard (4 accounts) | Current prices for VTI/VGT/QQQ/VOO/VMFXX | **Finnhub API** (free) | API key only |
| Empower 401k | Account balance | **Plaid** (if supported) → fallback Playwright | OAuth once |
| Optum HSA | HSA balance | **Plaid** | OAuth once |
| Ally Bank | Cash balance | **Plaid** | OAuth once |
| Credit Union | Cash balance | **Plaid** | OAuth once |
| Expenses | Transactions > $100 | **Plaid Transactions** (from bank accounts) | Same as above |
| VIX / Volatility | Market indicator | **FRED API** (free, no auth) | None |
| Market Sentiment | Fear & Greed | **FRED API** + web fetch | None |

**One-time setup** (OAuth per institution via Plaid) → after that, Claude fetches everything on each run.

---

## Architecture

```
/report command run
       │
       ├── 1. Fetch ETF prices (Finnhub)
       │        VTI, VGT, QQQ, VOO, VMFXX current price
       │        × known shares from VanguardAccounts.csv
       │        = Vanguard account values (no login!)
       │
       ├── 2. Fetch cash balances (Plaid)
       │        Ally, credit union, Empower 401k, Optum HSA
       │        Plaid access_token stored in .env
       │
       ├── 3. Fetch expense transactions (Plaid)
       │        Last 30 days from connected bank accounts
       │        Filter: amount > $100
       │
       ├── 4. Fetch market indicators (FRED API + web)
       │        VIX current level (FRED: VIXCLS series)
       │        10yr Treasury yield (FRED: GS10 series)
       │        Compare vs EvaluatingDownturns.md thresholds
       │
       └── 5. Generate snapshot
                Compare vs last snapshot in /report/snapshots/
                Write YYYYMMDD-AssetSnapshot.md
```

---

## Implementation Plan

### Phase 1: Vanguard Valuation via Price API (Highest Impact, No Auth)

**What:** Small Python script `src/fetch_prices.py` that:
1. Reads `VanguardAccounts.csv` (share counts already there)
2. Fetches current prices from Finnhub (free, 60 req/min)
3. Outputs `src/current_values.json` with calculated account values

**Why first:** Covers ~$900K of $1.09M portfolio with zero auth complexity.

```python
# example structure — not full implementation
symbols = ["VTI", "VGT", "QQQ", "VOO", "VMFXX"]
prices = {s: finnhub_client.quote(s)["c"] for s in symbols}
# multiply by shares from VanguardAccounts.csv → account values
```

**API key:** `FINNHUB_API_KEY` in `.env` (free tier: 60 req/min, plenty)

---

### Phase 2: Cash Balances via Plaid

**What:** `src/fetch_balances.py` using Plaid's Python SDK to call `/accounts/balance/get`

**One-time OAuth setup per institution:**
1. Run `src/plaid_link.py` → opens Plaid Link in browser → user logs into each bank once
2. Stores `access_token` per institution in `.env` or local secrets file
3. After setup: fully automated, tokens persist

**Institutions to connect:**
- Ally Bank (Plaid-supported)
- Local credit union (Plaid covers 9,700+ institutions)
- Empower Retirement (verify Plaid support — "Empower Retirement - Justworks" listed)
- Optum Financial (Plaid-supported for HSA)

**Plaid cost:** Free development tier covers personal use. ~$0/mo for low transaction volume.

---

### Phase 3: Expense Transactions via Plaid

Same Plaid connection as Phase 2. Call `/transactions/get` with date range = current period.

Filter logic in the report command:
- Amount > $100 = flagged large expense
- Categorize by Plaid's built-in merchant category codes
- Exclude investment-related transfers

---

### Phase 4: Market Volatility via FRED API

FRED is free, no auth required, covers VIX and yield curve data.

```
GET https://api.stlouisfed.org/fred/series/observations?series_id=VIXCLS&api_key=FREE_KEY&limit=5
GET https://api.stlouisfed.org/fred/series/observations?series_id=GS10&api_key=FREE_KEY&limit=2
GET https://api.stlouisfed.org/fred/series/observations?series_id=T10Y2Y&api_key=FREE_KEY&limit=2
```

Risk scoring: reuse thresholds from `report/20260121_EvaluatingDownturns.md` methodology
- VIX < 15 = complacency, VIX > 30 = fear/opportunity
- Yield curve (T10Y2Y) inversion = recession signal
- Calculate simplified risk score vs the 68/100 baseline in the downturn report

---

### Phase 5: `/report` Claude Command

Create `.claude/commands/report.md` — prompt that orchestrates the whole flow:
1. Run `src/fetch_prices.py` → get Vanguard values
2. Run `src/fetch_balances.py` → get cash balances
3. Run `src/fetch_transactions.py` → get large expenses
4. Fetch FRED indicators
5. Read previous snapshot for period delta
6. Write `report/snapshots/YYYYMMDD-AssetSnapshot.md`

---

### Phase 6 (Optional): Scheduled via CronCreate

After Phase 1-5 works manually, schedule weekly Monday run:
- CronCreate → `0 8 * * 1`
- Agent runs all fetch scripts, generates report
- Optionally posts summary to Slack (MCP available)

---

## Report Output Structure

```markdown
# Asset Snapshot — 2026-05-31

## Net Worth: $1,147,283 (+$57,245 this month, +5.2%)

## Account Balances
| Account | Type | Value | Δ Month | Data |
|---------|------|-------|---------|------|
| Vanguard #7021 | Brokerage | $854,xxx | +$xx,xxx | live |
| Vanguard #3195 | IRA | $115,xxx | +$x,xxx | live |
| Vanguard #3993 | IRA | $71,xxx | +$x,xxx | live |
| Vanguard #8511 | Taxable | $107,xxx | +$x,xxx | live |
| Empower 401k | 401k | $xxx,xxx | — | Plaid |
| Optum HSA | HSA | $xx,xxx | — | Plaid |
| Ally Bank | Cash | $xx,xxx | — | Plaid |
| Credit Union | Cash | $x,xxx | — | Plaid |

## Holdings Detail (Vanguard)
[shares × live price per symbol, % of portfolio, vs target allocation]

## Large Expenses This Period
[Plaid transactions > $100, categorized]

## Market Volatility Assessment
VIX: XX (threshold: >25 = elevated, >35 = crisis)
Yield Curve: X bps (inverted/normal/steep)
Risk Score: XX/100 — [Hold / Trim equities / Raise cash]
[vs methodology in 20260121_EvaluatingDownturns.md]
```

---

## Files to Create

| File | Purpose |
|------|---------|
| `src/fetch_prices.py` | Finnhub ETF prices × known shares → Vanguard values |
| `src/fetch_balances.py` | Plaid `/accounts/balance/get` → cash accounts |
| `src/fetch_transactions.py` | Plaid `/transactions/get` → large expenses |
| `src/plaid_link.py` | One-time OAuth setup per institution |
| `.claude/commands/report.md` | Claude command that orchestrates all scripts |
| `report/snapshots/` | Output directory |
| `.env.example` | Template showing required env vars |

Required env vars: `FINNHUB_API_KEY`, `PLAID_CLIENT_ID`, `PLAID_SECRET`, `PLAID_ACCESS_TOKEN_ALLY`, `PLAID_ACCESS_TOKEN_EMPOWER`, etc.

---

## Confirmed Decisions

- **Language:** Python (official Plaid + Finnhub SDKs)
- **Secrets:** `.env` file (gitignored)
- **Approach:** Manual `/report` command first; scheduling later
- **Plaid tier:** Start in sandbox to test, promote to development for live data

## Remaining Questions

1. **Empower 401k** — Confirm if accessible via Plaid; Playwright fallback if not
2. **VanguardAccounts.csv** — Needs periodic share count updates when trades are made (still manual, but infrequent for a buy-and-hold investor)

---

## Verification

1. Run `python src/fetch_prices.py` → confirm calculated Vanguard values match last known snapshot within ~5%
2. Run `python src/fetch_balances.py` → confirm bank balances pulled
3. Run `/report` in Claude Code → confirm snapshot file written to `/report/snapshots/`
4. Confirm period delta vs previous snapshot is calculated correctly
5. Confirm FRED data populates volatility section
