# Overview

A daily weekly or monthly report that pull down all investment banking and asset totals into a quick summary of net worth. This report will also identify large changes in value and make recommendations based on market conditions.

# Objective

The main objective of this report would be to get a snapshot of current assets and determine if actions should be taken to either hedge against downturns or potential opportunities for investment. This report could also be turned into an alert if our conditions hit a specific scenario.

# Investor Type

I am a long-term investor that buys and holds for a significant amount of time. I don't want to play a daily market and incur the challenges of having to watch assets often. I try to sell some of my assets before the down turn and then attempt to buy back the assets after they have decreases 5%.

# Assets

A type of assets I'm looking to report on include
* 401(k) at Justworks Empower
* IRAs at Vanguard
* HSA investments at Justworks Optum Financial
* Bank accounts at Ally Bank and local credit union
* Rocket Money for budgeting and expenses

# Report

The report would be in a markdown file created in the /report/snapshots directory and named {YYYYMMDD}-AssetSnapshot. The report should contain the following sections:

* Table of account values, change since last period (day, weekly, or monthly)
* Each account's holdings type (e.g. mutual funds, index, cash), name and it's return rate for the period.
* Current expense for the period, identified large expenses over $100
* Current trends in volatility, see @report/20260121_EvaluatingDownturns.md for ways to determine this

