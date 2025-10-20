---
description: Load investment portfolio context and previous analysis
---

Please read and load the full context from @CLAUDE.md to understand:

1. **Current Portfolio Status**
   - $1,090,037.83 across 4 accounts
   - Holdings: VTI (56%), VGT (23%), QQQ (19%), VOO/VTSAX (2%), VMFXX (0.1%)
   - Performance: 62.5% total return, 13.4% annualized (Feb 2021 - Oct 2025)

2. **Key Issues Identified**
   - Over-concentrated in tech (42% in VGT + QQQ)
   - Redundant holdings (VTI + VTSAX + VOO overlap)
   - QQQ has higher fees than VGT (0.20% vs 0.09%)
   - No bond allocation (0%)
   - No international exposure (0%)
   - Inappropriate risk level for age 45

3. **Recommended Actions**
   - Sell all QQQ ($205K) - replace with VGT or diversify
   - Consolidate VTI/VTSAX/VOO → keep only VTI
   - Add bonds (BND), international (VXUS), dividends (VYM), real estate (VNQ)
   - Reduce tech from 42% to 15-25%
   - Follow 5-phase rebalancing strategy through retirement at age 65

4. **Generated Reports**
   - `report/Holdings.md` - Detailed holdings analysis with benchmarks
   - `report/RetirementStrategy.md` - 20-year retirement rebalancing plan
   - `report/QQQ_vs_VGT_Comparison.md` - ETF comparison (VGT wins)

5. **Data Files**
   - `src/VanguardHoldings.csv` - Current holdings
   - `src/VanguardPerformance.csv` - Monthly performance (57 months)
   - `src/ETFs.csv` - Vanguard ETF benchmarks
   - `src/Inflation.csv` - Historical inflation data (2000-2025)

**Goal:** Retire at age 65 (20 years) with $4.5-5M to support $180-225K annual income until age 90, with mortgage fully paid off by age 60.

After loading context, ask: "What would you like to work on today - portfolio updates, rebalancing execution, performance tracking, or strategy refinement?"
