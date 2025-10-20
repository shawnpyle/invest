# Overview

Generates various reports about current investments and makes recommendations based on available market data.

## Source

Vanguard Activity (Holdings & Trades): https://personal1.vanguard.com/ofu-open-fin-exchange-webapp/ofx-welcome
Vanguard Performance: https://personal-performance.web.vanguard.com/
Vanguard ETFs: https://advisors.vanguard.com/investments/etfs

Inflation: https://data.bls.gov/pdq/SurveyOutputServlet & https://www.investopedia.com/inflation-rate-by-year-7253832

## Prompts

### Holdings

```txt
Given my current investment holdings (mutual funds or ETF) in @src/VanguardHoldings.csv spanning multiple accounts and the recent performance in @src/VanguardPerformance.csv, provide a markdown report that provides information (markdown tables preferred) for each holding in @report/Holdings.md. This reports should include the information for each holding including
* Name of investment
* Symbol of investment
* Link to read more about the investment
* When it was first purchased
* How long it has been held (time from purchase to now in years and months)
* Total rate of return
* Average rate of return each month
* Highest rate of return and month it occurred in
* Lowest rate of return and month it occurred in
* Difference between the inception rate of return in @src/ETFs.csv
```

### Rebalancing Strategy

```txt
Based on my age of 45 and retirement at 65, recommend a rebalancing strategy in @report/RebalanceStrategy.md for every 5 years until retirement. Suggest ETFs that are contained in @src/ETFs.csv that will help ensure the objectives of
* Having enough money to live until I am 90
* Live comfortably in a home that is fully owned (no loan) where my average expenses are $2000
* Accounts for average US annular inflation averages (see @src/Inflation.csv)
```

