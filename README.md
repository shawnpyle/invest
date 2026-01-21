# Investment AI - Personal Portfolio Analysis

Comprehensive investment portfolio analysis and retirement planning system. Generates detailed reports on current holdings, benchmarks performance against Vanguard ETFs, and provides a 20-year rebalancing strategy to retire at 65 with sufficient income until age 90.

**Portfolio Value:** $1,090,037.83 | **Age:** 45 | **Retirement Goal:** Age 65 with $4.5-5M

> **Quick Start:** Run `/context` to load full portfolio context in Claude Code

---

## Source

1. Vanguard Activity (Holdings & Trades): https://personal1.vanguard.com/ofu-open-fin-exchange-webapp/ofx-welcome
1. Vanguard Performance: https://personal-performance.web.vanguard.com/ (see [formatted Google Sheet](https://docs.google.com/spreadsheets/d/1-apsKuNGtCgfhYE7LQepR-dEl7HS01V4CI2TWeCRmB4/edit?gid=0#gid=0))
1. Vanguard ETFs: https://advisors.vanguard.com/investments/etfs
1. Inflation: https://data.bls.gov/pdq/SurveyOutputServlet & https://www.investopedia.com/inflation-rate-by-year-7253832

## Key Features
- ✅ Portfolio holdings analysis across 4 accounts
- ✅ Performance tracking (Feb 2021 - Present)
- ✅ Benchmark comparison with 100+ Vanguard ETFs
- ✅ 5-phase retirement rebalancing strategy
- ✅ Inflation-adjusted retirement projections
- ✅ ETF comparison and recommendations
- ✅ Auto-loading context for Claude Code

---

## Quick Start

### For Claude Code Users

```bash
# Load full portfolio context
/context

# Update portfolio data
/update

# Get rebalancing guidance
/rebalance

# Analyze specific investments
/analyze
```

### For Manual Review

1. **Read `CLAUDE.md`** - Complete session context (start here!)
2. **Review Reports** in `report/` directory
3. **Check Data Files** in `src/` directory

---

## Current Status

### Portfolio Summary
- **Total Value:** $1,090,037.83
- **Total Return:** 62.5% (Feb 2021 - Oct 2025)
- **Annualized Return:** 13.4%
- **Holding Period:** 4 years, 8 months

### Major Holdings
| Symbol | Value | % | Status |
|--------|-------|---|--------|
| VTI | $609,669 | 56% | ✓ Keep |
| VGT | $251,836 | 23% | ⚠ Reduce |
| QQQ | $204,739 | 19% | ❌ Sell |

### Key Issues Identified
1. ❌ Over-concentrated in tech (42%)
2. ❌ QQQ higher fees (0.20% vs VGT's 0.09%)
3. ❌ Redundant holdings (VTI/VTSAX/VOO)
4. ❌ No bonds (0%)
5. ❌ No international (0%)

### Recommended Actions
- Sell QQQ ($205K) and consolidate holdings
- Add bonds (8%), international (10%), dividends (10%)
- Reduce tech from 42% to 15-25%
- Save $225/year in fees

---

## Project Structure

```
invest-ai/
├── CLAUDE.md                      # 📘 Full context file (LOAD THIS FIRST!)
├── README.md                      # 📄 This file
├── .claude/commands/              # 🤖 Claude Code slash commands
│   ├── context.md                # Load context
│   ├── update.md                 # Update data
│   ├── rebalance.md              # Rebalancing guidance
│   └── analyze.md                # Investment analysis
├── src/                          # 📊 Data files
│   ├── VanguardHoldings.csv      # Current holdings
│   ├── VanguardPerformance.csv   # Monthly performance (57 months)
│   ├── ETFs.csv                  # 100 Vanguard ETF benchmarks
│   └── Inflation.csv             # US CPI data (2000-2025)
└── report/                       # 📈 Generated reports
    ├── Holdings.md               # Portfolio analysis + benchmarks
    ├── RetirementStrategy.md     # 20-year rebalancing plan
    └── QQQ_vs_VGT_Comparison.md  # ETF comparison (VGT wins)
```

---

## Data Sources

### Portfolio Data
- **Holdings:** https://personal1.vanguard.com/ofu-open-fin-exchange-webapp/ofx-welcome
- **Performance:** https://personal-performance.web.vanguard.com/
- **ETF Data:** https://advisors.vanguard.com/investments/etfs

### Economic Data
- **Inflation (CPI-U):** https://data.bls.gov/pdq/SurveyOutputServlet
- **Historical Inflation:** https://www.investopedia.com/inflation-rate-by-year-7253832

### Update Frequency
- **Monthly:** Performance data
- **Quarterly:** Holdings snapshot
- **Annually:** Full review + rebalancing

---

## Generated Reports

### 1. Holdings.md
**Detailed portfolio analysis including:**
- Individual holding breakdowns with current values
- Performance vs benchmarks (VTI, VGT, VOO)
- Monthly performance statistics
- Top 5 best/worst months
- Account distribution
- Risk assessment and recommendations

**Key Finding:** 13.4% annualized return beats VTI's 9.20% historical average by 4.2% due to tech overweight.

### 2. RetirementStrategy.md
**5-phase rebalancing plan including:**
- Age-based allocations (45, 50, 55, 60, 65+)
- Target portfolio values and income projections
- Specific ETF recommendations per phase
- Inflation-adjusted retirement needs
- Mortgage payoff strategy (age 60)
- Tax optimization and risk management

**Key Projection:** $4.8M by age 65 → $180-225K annual income for 25 years.

### 3. QQQ_vs_VGT_Comparison.md
**Head-to-head ETF comparison including:**
- 10-year historical performance analysis
- Expense ratio impact calculations
- Holdings overlap assessment
- Pros/cons of each fund
- Three rebalancing scenarios
- Tax considerations

**Key Finding:** VGT wins with 23.45% 10-year return vs QQQ's 18.72%, plus 55% lower fees (0.09% vs 0.20%).

---

## Key Insights

### Performance Analysis
- **Your Return:** 13.4% annualized (Feb 2021 - Oct 2025)
- **VTI Benchmark:** 9.20% annualized (since inception)
- **Outperformance:** +4.2% annually due to tech concentration
- **Best Month:** May 2025 (+7.66%)
- **Worst Month:** April 2022 (-10.45%)

### Retirement Projections

| Age | Years Away | Target Value | Allocation | Key Action |
|-----|-----------|--------------|------------|------------|
| 45 (Now) | 0 | $1.09M | 70/20/10 | Diversify, reduce tech |
| 50 | 5 | $1.6M | 55/35/10 | Eliminate VGT |
| 55 | 10 | $2.5M | 40/40/20 | Consider mortgage payoff |
| 60 | 15 | $3.6M | 35/50/15 | **PAY OFF MORTGAGE** |
| 65 | 20 | $4.8M | 25/50/25 | **RETIRE** |

*Allocation: Stocks / Bonds / Cash+Alternatives*

### Inflation Context
- **Long-term average (2000-2025):** 2.5%
- **Planning assumption:** 2.5% for retirement needs
- **$80K today** = **$131K at age 65** (20 years)
- **Portfolio income target:** $180-225K annually (inflation-adjusted)

---

## Action Items

### Immediate (This Month)
- [ ] Sell all QQQ ($204,739)
- [ ] Consolidate VTSAX/VOO → VTI ($22,872)
- [ ] Sell 50% VGT ($125,918) to reduce tech
- [ ] Buy VYM ($109K), VXUS ($109K), BND ($87K), VNQ ($25K)
- [ ] Result: Tech 42%→15%, Add bonds/international/real estate

### This Quarter
- [ ] Review allocation drift
- [ ] Monitor performance vs 8% target
- [ ] Track expense savings from QQQ→VGT switch
- [ ] Update performance data

### This Year
- [ ] Full annual portfolio review
- [ ] Tax-loss harvest if applicable
- [ ] Review emergency fund
- [ ] Update retirement projections

### Milestone Reviews
- [ ] Age 50 (2030): Major rebalance to 55/35/10
- [ ] Age 55 (2035): Shift to 40/40/20, mortgage planning
- [ ] Age 60 (2040): PAY OFF MORTGAGE, shift to 35/50/15
- [ ] Age 65 (2045): Implement retirement allocation

---

## Recommended ETFs (All Vanguard)

### Core Holdings
- **VTI** (0.03%) - Total US Stock Market
- **VYM** (0.06%) - High Dividend Yield (2.53% yield)
- **VIG** (0.05%) - Dividend Appreciation

### International
- **VXUS** (0.05%) - Total International Stock
- **VEA** (0.03%) - FTSE Developed Markets
- **VYMI** (0.17%) - Intl High Dividend (4.28% yield)

### Bonds
- **BND** (0.03%) - Total Bond Market (4.02% yield)
- **VCIT** (0.03%) - Corporate Bonds (4.88% yield)
- **VTEB** (0.03%) - Tax-Exempt Municipal Bonds
- **BSV** (0.03%) - Short-Term Bonds

### Alternatives
- **VNQ** (0.13%) - Real Estate (3.51% yield)
- **VMFXX** (0.11%) - Money Market (~4.5% yield)

---

## Example Prompts

### Initial Analysis
```txt
Given my current investment holdings in @src/VanguardHoldings.csv spanning
multiple accounts and recent performance in @src/VanguardPerformance.csv,
provide a markdown report in @report/Holdings.md including:
* Name and symbol of each investment
* Link to read more about the investment
* First purchase date and holding period
* Total and average monthly rate of return
* Highest/lowest return months
* Comparison to inception rates in @src/ETFs.csv
```

### Retirement Strategy
```txt
Based on my age of 45 and retirement at 65, recommend a rebalancing
strategy for today, in 5 years, and in 10 years. Suggest ETFs from
@src/ETFs.csv that help ensure:
* Enough money to live until age 90
* Fully owned home (no mortgage)
* Account for inflation averages in @src/Inflation.csv
```

### ETF Comparison
```txt
Using historical rates, compare QQQ to VGT investments and make a
recommendation of which one to use.
```

---

## Key Metrics to Track

### Portfolio Health
- Current value vs target ($1.09M → $1.6M by age 50)
- Annualized return vs 8% target
- Tech allocation vs 15-25% target
- Bond allocation vs 8% target
- International vs 10% target

### Cost Efficiency
- Annual expense ratio savings (target: +$225/year from QQQ switch)
- Portfolio weighted average expense ratio
- Tax efficiency improvements

### Retirement Readiness
- Years to retirement: 20
- Target portfolio at 65: $4.5-5M
- Projected annual income: $180-225K
- Mortgage payoff timeline: Age 60
- Emergency fund status: 3-6 months

---

## Maintenance

### Monthly
1. Download new performance data from Vanguard
2. Add new row to `src/VanguardPerformance.csv`
3. Run `/update` to recalculate metrics

### Quarterly
1. Download holdings snapshot
2. Update `src/VanguardHoldings.csv`
3. Check allocation drift (>5% triggers rebalance)
4. Run `/context` then `/analyze` for drift analysis

### Annually
1. Full portfolio review
2. Rebalance if needed
3. Update all reports
4. Review retirement projections
5. Adjust strategy for life changes

### Milestone Events
- **Age 50:** Major rebalance + eliminate VGT
- **Age 55:** Consider mortgage payoff
- **Age 60:** Execute mortgage payoff
- **Age 65:** Transition to retirement allocation

---

## Version History

**v1.0 - October 19, 2025**
- ✅ Initial portfolio analysis ($1.09M, 62.5% return)
- ✅ Created Holdings.md with benchmark comparisons
- ✅ Created RetirementStrategy.md with 5-phase plan
- ✅ Created QQQ_vs_VGT_Comparison.md
- ✅ Identified issues: tech concentration, overlap, fees
- ✅ Set up Claude Code context loading system
- ✅ Recommended immediate actions (sell QQQ, diversify)

**Next Review:** October 2026 (annual)

---

## Getting Help

### Using Claude Code
```bash
/context     # Load full portfolio context
/update      # Update portfolio data
/rebalance   # Get rebalancing guidance
/analyze     # Analyze specific investments
```

### Manual Process
1. Read `CLAUDE.md` for complete context
2. Review reports in `report/` directory
3. Check data files in `src/` directory
4. Follow recommended actions

### Key Questions?
- **"Should I sell QQQ?"** → Yes, VGT has better returns and lower fees
- **"Too much tech?"** → Yes, 42% is too high for age 45. Reduce to 15-25%
- **"When to pay off mortgage?"** → Age 60 when portfolio hits $3.6M
- **"How much at retirement?"** → Target $4.5-5M for $180-225K annual income

---

## Contact & Updates

**Project Owner:** Personal portfolio
**Location:** `/Users/spyle/projects/personal/invest-ai/`
**Last Updated:** October 19, 2025
**Next Major Rebalance:** Age 50 (2030)

---

**Goal:** Retire at 65 with $4.5-5M, mortgage-free home, and $180-225K annual income until age 90! 🎯

