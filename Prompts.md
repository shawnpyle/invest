# Prompts

## Holdings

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

## Rebalancing Strategy

```txt
Based on my age of 45 and retirement at 65, recommend a rebalancing strategy in @report/RebalanceStrategy.md for every 5 years until retirement. Suggest ETFs that are contained in @src/ETFs.csv that will help ensure the objectives of
* Having enough money to live until I am 90
* Live comfortably in a home that is fully owned (no loan) where my average expenses are $2000 per month
* Accounts for average US annular inflation averages (see @src/Inflation.csv)
```

## Comparison

```txt
Compare these funds: VOO, VTI, VTSAX. Please provide the fund objectives, expense ratios, average return over various periods of time, and other information useful in understanding the differences between these funds. Use @src/ETFs.csv for return data. Create a markdown report in the `report/` directory for the comparison.
```
