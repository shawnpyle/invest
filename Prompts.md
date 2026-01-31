# Prompts

## Holdings

```txt
Update @report/Holdings.md with updated values in files referenced in this original prompt:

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

## Tax Reduction

```txt
I am married with 3 children, own and live in a single family with a mortgage, have about $1 million invested in ETFs within traditional and Roth IRAs, own two cars, and carry no other debt. My wife and I both work providing close to $200,000 annually. From time to time, I do odd jobs through my LLC for additional income. I also contribute close to $20,000 to charitable organizations during the year., As a tax accountant, recommend to me the best ways to lower my taxable income thereby reducing the amount of taxes I have to pay filing jointly. I want to pay as little tax as possible. Where possible, please provide IRS publication numbers (e.g. Form 1040 or Form W-4) and a URL to access this publication. Please provide a report about how to limit taxable income and reducing taxes in @report/TaxStrategies.md.
```

## Market Downturn

```txt
Create @report/EvaluatingDownturns.md report that determines how to spot if the US market is ready for a downturn, where market prices fall and enter a bear market. List different ways to determine bubbles or other indicators that would likely mean that the market is going to correct. Where possible, provide URLs to indicators that can be checked often. Provide a score about the current state of the US market.
```

```txt
Based on the evaluation in @report/EvaluatingDownturns.md and my current @src/VanguardAccounts.csv, provide @report/DownturnRecommendation.md on rebalancing that would handle a 10-15% market correction but yet stay relatively aggressive to capitalize on the bull market that follows.
```

## Reminders/Alerts

```txt
Make some recommendations on how to get market alerts for things detailed in @report/DownturnRecommendation.md and @report/EvaluatingDownturns.md. If there isn't a free solution, recommend low-cost options. If there isn't anything, provide some ideas on how to implement such a solution to time market downturns and upturns. Put recommendations in @report/AlertRecommendation.md.
```
