# Market Alert Systems & Monitoring Solutions

**Report Date:** January 31, 2026
**Purpose:** Set up automated alerts for indicators in EvaluatingDownturns.md and DownturnRecommendation.md
**Goal:** Catch market downturns early and time entry points during corrections

---

## Executive Summary

This guide provides **free and low-cost solutions** to monitor the 20+ indicators identified in your investment reports. The strategy uses a **3-tier approach**:

1. **Tier 1 - Critical Alerts (Check Daily):** VIX, S&P 500 levels, market breadth
2. **Tier 2 - Important Alerts (Check Weekly):** Unemployment, jobless claims, sentiment
3. **Tier 3 - Monthly Reviews:** Valuation metrics, economic indicators

**Cost Breakdown:**
- **Free Solution:** $0/month (covers 80% of needs)
- **Enhanced Solution:** $15-30/month (covers 95% of needs)
- **Professional Solution:** $50-100/month (covers 100% with automation)
- **DIY Custom Solution:** $0-5/month (time investment required)

---

## Table of Contents

1. [Free Alert Solutions (Recommended Starting Point)](#1-free-alert-solutions)
2. [Low-Cost Premium Solutions ($15-30/month)](#2-low-cost-premium-solutions)
3. [Professional Solutions ($50-100/month)](#3-professional-solutions)
4. [DIY Custom Solutions (For Tech-Savvy Users)](#4-diy-custom-solutions)
5. [Alert Setup Guide by Indicator](#5-alert-setup-guide-by-indicator)
6. [Complete Alert Checklist](#6-complete-alert-checklist)
7. [Sample Alert Templates](#7-sample-alert-templates)

---

## 1. Free Alert Solutions

### 1.1 TradingView Free (Recommended)

**What You Get:**
- 1 free price alert (limited but useful)
- Real-time charts for VIX, S&P 500, moving averages
- Technical indicators included
- Mobile app with push notifications

**Best Use Cases:**
- Alert #1: S&P 500 drops 5% from current level
- Monitor: VIX, 200-day MA, market breadth visually

**Setup Instructions:**

1. **Create Free Account:** [TradingView.com](https://www.tradingview.com/)

2. **Set Up Your Critical Alert (S&P 500 5% Drop):**
   ```
   Step 1: Search for "SPY" (S&P 500 ETF)
   Step 2: Click "Alert" button (bell icon, top toolbar)
   Step 3: Set condition: "Crossing Down"
   Step 4: Calculate 5% below current:
           Current SPY: $XXX
           Alert price: $XXX * 0.95 = $___
   Step 5: Set notification: Email + Push notification
   Step 6: Name: "SPY Down 5% - Deploy Cash Phase 1"
   ```

3. **Create Watchlist for Daily Visual Checks:**
   ```
   Add to watchlist:
   - SPY (S&P 500)
   - VIX (Volatility)
   - QQQ (Nasdaq)
   - VGT (Your tech holding)
   - VTI (Your core holding)
   ```

4. **Add Key Indicators to Charts:**
   ```
   On SPY chart, add:
   - 50-day Simple Moving Average (SMA)
   - 200-day Simple Moving Average (SMA)
   - Volume indicator

   Visual check daily: Is SPY above or below 200-day MA?
   ```

**Pro Tip:** Bookmark a TradingView "multi-chart" layout with SPY, VIX, and breadth indicators for quick daily checks.

**Limitations:**
- Only 1 alert on free plan
- No automated data export
- Limited historical data access

---

### 1.2 Yahoo Finance Alerts (Free)

**What You Get:**
- Unlimited price alerts (huge advantage over TradingView free)
- Email notifications
- Portfolio tracking

**Best Use Cases:**
- Multiple price-level alerts for SPY
- VIX spike alerts
- Individual stock holdings alerts

**Setup Instructions:**

1. **Add Symbols to Watchlist:** [Yahoo Finance](https://finance.yahoo.com/)
   - Click "My Portfolio"
   - Add: SPY, VIX, VGT, VTI, QQQ

2. **Set Price Alerts:**
   ```
   For SPY (Current: $XXX):
   Alert 1: SPY drops to $XXX (5% decline)
   Alert 2: SPY drops to $XXX (10% decline) - "Deploy Phase 2"
   Alert 3: SPY drops to $XXX (12% decline)
   Alert 4: SPY drops to $XXX (15% decline) - "Maximum deployment"
   Alert 5: SPY crosses below 200-day MA

   For VIX:
   Alert 1: VIX crosses above 20 - "Caution"
   Alert 2: VIX crosses above 25 - "Elevated fear"
   Alert 3: VIX crosses above 30 - "High fear - deploy cash"
   Alert 4: VIX crosses above 40 - "Panic - capitulation opportunity"

   For VGT (Your largest tech position):
   Alert 1: VGT drops 10%
   Alert 2: VGT drops 15% - "Buying opportunity"
   Alert 3: VGT drops 20%
   ```

3. **How to Set Each Alert:**
   ```
   1. Search for symbol (e.g., "SPY")
   2. Click "..." menu (top right of quote)
   3. Select "Price Alert"
   4. Choose "Greater than" or "Less than"
   5. Enter target price
   6. Enable email notification
   7. Click "Create Alert"
   ```

**Advantages:**
- Unlimited alerts (major win)
- Simple interface
- Reliable email delivery
- Free forever

**Limitations:**
- No SMS/push notifications (email only)
- No custom indicators beyond price
- No technical analysis tools

---

### 1.3 Google Finance Watchlist (Free)

**What You Get:**
- Real-time quotes
- Simple portfolio tracking
- Email alerts for major moves

**Best Use Cases:**
- Quick portfolio overview
- Secondary backup for price monitoring

**Setup:**
1. Go to [Google Finance](https://www.google.com/finance/)
2. Search for symbols and click "Follow" star icon
3. Access from Google search: Type "SPY stock" to see quick quote

**Advantages:**
- Integrated with Google ecosystem
- Fast quote lookup via search
- Clean, simple interface

**Limitations:**
- Limited alert functionality
- Basic features only
- No advanced analysis

---

### 1.4 FRED Email Alerts (Free - Government Data)

**What You Get:**
- Email alerts when economic data updates
- Official source for: Unemployment, Sahm Rule, Yield Curve, Fed data
- Completely free from Federal Reserve

**Setup Instructions:**

1. **Create FRED Account:** [FRED St. Louis Fed](https://fred.stlouisfed.org/)

2. **Subscribe to Key Economic Series:**

   **Critical Indicators to Subscribe:**
   ```
   Series ID: UNRATE
   Name: Unemployment Rate
   Alert: Email when new data released (monthly, first Friday)

   Series ID: SAHMREALTIME
   Name: Sahm Rule Recession Indicator
   Alert: Email when updated (monthly)

   Series ID: T10Y2Y
   Name: 10-Year minus 2-Year Treasury Spread
   Alert: Email when crosses below 0 (inversion)

   Series ID: ICSA
   Name: Initial Jobless Claims
   Alert: Email weekly (every Thursday)

   Series ID: VIXCLS
   Name: CBOE VIX Index
   Alert: Email daily if available

   Series ID: WALCL
   Name: Fed Balance Sheet (Total Assets)
   Alert: Email weekly (every Thursday)
   ```

3. **How to Subscribe:**
   ```
   1. Search for series ID (e.g., "UNRATE")
   2. Click "Add to My Data List"
   3. Go to "My Data Lists"
   4. Enable email notifications for updates
   ```

**Pro Tip:** Create custom FRED graphs with trigger lines (e.g., Sahm Rule at 0.50 threshold) and check monthly.

---

### 1.5 Email Alerts from Official Sources (Free)

**Conference Board - Leading Economic Index:**
- Sign up: [Conference Board Email Alerts](https://www.conference-board.org/topics/us-leading-indicators)
- Frequency: Monthly (around 20th of month)
- Alert: Email when LEI report published

**Bureau of Labor Statistics - Employment Situation:**
- Sign up: [BLS Email Subscriptions](https://www.bls.gov/bls/list.htm)
- Subscribe to: "Employment Situation Summary" (monthly, first Friday)
- Gets you: Unemployment, jobless claims, employment data

**Federal Reserve - FOMC Statements:**
- Sign up: [Fed Email Updates](https://www.federalreserve.gov/subscribe.htm)
- Subscribe to: "Press Releases" and "FOMC Statements"
- Gets you: Rate decisions, policy changes, meeting minutes

---

### 1.6 MarketWatch Virtual Portfolio (Free)

**What You Get:**
- Free portfolio tracking
- Gain/loss alerts
- News alerts for holdings

**Setup:**
1. Create account: [MarketWatch](https://www.marketwatch.com/)
2. Create Virtual Portfolio with your holdings
3. Set alerts for price changes, news, earnings

**Best Use:**
- Track actual portfolio performance
- News alerts for VGT, VTI, VXUS earnings
- Sector rotation monitoring

---

## 2. Low-Cost Premium Solutions ($15-30/month)

### 2.1 TradingView Pro ($14.95/month)

**What You Get:**
- **30 price alerts** (vs 1 on free)
- 5 indicators per chart (vs 3)
- Ad-free experience
- Multiple chart layouts
- Bar replay feature

**Worth It If:**
- You want comprehensive price alerts for all correction levels
- You trade actively or check markets daily
- You value clean interface and mobile app

**Recommended Alerts to Set Up (Using All 30):**

```
S&P 500 Levels (10 alerts):
- SPY: -2%, -5%, -7%, -10%, -12%, -15%, -20%
- SPY: crosses above/below 200-day MA
- SPY: crosses above/below 50-day MA
- SPY: 50-day crosses below 200-day (Death Cross)

VIX Levels (5 alerts):
- VIX: 15, 20, 25, 30, 40

Your Holdings (10 alerts):
- VGT: -5%, -10%, -15%, -20%, +20% (trim trigger)
- VTI: -10%, -15%
- VXUS: -10%, -15%
- BND: +5% (unexpected flight to safety)
- Monitor dividend dates for VYM, VIG

Market Breadth (3 alerts):
- NYSE Advance/Decline Line: new low
- S&P 500 new highs vs new lows ratio
- Percentage of stocks above 200-day MA

Volatility Products (2 alerts):
- MOVE Index (bond volatility) spikes
- Credit spreads widening (HYG/LQD ratio)
```

**Pro Tip:** Use "Alert Groups" to organize by urgency (Critical/Important/Monitoring).

**Link:** [TradingView Pro](https://www.tradingview.com/gopro/)

---

### 2.2 Koyfin (Free + $29/month Premium)

**What You Get:**
- Free tier: Real-time data, advanced charting
- Premium: Alerts, screeners, more data
- Excellent for breadth indicators
- Clean institutional-grade interface

**Best Use Cases:**
- Market breadth analysis
- Sector rotation monitoring
- Economic indicator dashboards
- Creating custom watchlists

**Setup:**
1. Free account: [Koyfin.com](https://www.koyfin.com/)
2. Build dashboard with:
   - S&P 500 vs 200-day MA
   - VIX chart
   - Advance/Decline Line
   - New Highs/Lows
   - Put/Call Ratio

**Worth It If:**
- You want professional-grade tools
- Market breadth analysis is important to you
- You prefer cleaner interface than TradingView

---

### 2.3 Seeking Alpha Premium ($19.99/month)

**What You Get:**
- News alerts for your holdings
- Earnings call transcripts
- Analyst ratings changes
- Market commentary and analysis
- Portfolio tracking

**Best Use Cases:**
- News-driven alerts (Fed announcements, earnings)
- Sector analysis and rotation ideas
- Dividend tracking for VYM, VIG
- Insider trading alerts

**Worth It If:**
- You want fundamental analysis and news
- You follow specific stocks/ETFs closely
- You value expert commentary

**Link:** [Seeking Alpha Premium](https://seekingalpha.com/premium)

---

### 2.4 ThinkorSwim by Schwab (Free with Account)

**What You Get:**
- Professional-grade platform (completely free)
- Unlimited alerts
- Advanced technical indicators
- Paper trading
- Requires Charles Schwab brokerage account

**Major Advantage:**
- FREE if you have Schwab account
- Institution-quality tools
- Unlimited price, study, and conditional alerts

**Setup:**
1. Open Schwab account (no minimum, no fees if you don't trade)
2. Download thinkorswim desktop or mobile app
3. Set up watchlists and alerts

**Best Use:**
- If you're willing to open a Schwab account
- Want professional tools for free
- Need complex conditional alerts

**Worth It If:**
- You don't mind opening brokerage account
- You want maximum features for $0
- You may use Schwab for trading anyway

---

## 3. Professional Solutions ($50-100/month)

### 3.1 Bloomberg Terminal Lite / Bloomberg.com ($39/month)

**What You Get:**
- Bloomberg news and data
- Real-time quotes
- Economic calendar
- Analyst estimates
- Market-moving news alerts

**Best Use:**
- Professional-grade news flow
- Economic data releases
- Fed/central bank monitoring
- Institutional-quality information

**Worth It If:**
- You're managing $1M+ portfolio
- Timing is critical to your strategy
- You want institutional-grade data

---

### 3.2 Barchart Premier ($49.99/month)

**What You Get:**
- Unlimited custom alerts
- Advanced technical indicators
- New highs/lows data
- Put/Call ratio alerts
- Insider trading alerts
- Options flow data

**Best Use Cases:**
- Market breadth monitoring (new highs/lows)
- Put/call ratio tracking
- Insider trading activity
- Options unusual activity

**Worth It If:**
- Market breadth is critical to your strategy
- You want professional sentiment indicators
- $50/month fits your portfolio size

**Link:** [Barchart Premier](https://www.barchart.com/premier)

---

### 3.3 Option Alpha (Free + $99/month Pro)

**What You Get:**
- VIX-based alerts and strategies
- Put/call ratio analysis
- Options flow monitoring
- Automated trading bots (Pro)

**Best Use Cases:**
- VIX spike alerts
- Volatility trading strategies
- Put/call ratio extremes
- Hedging opportunities

**Worth It If:**
- You use options for hedging
- VIX monitoring is core to your strategy
- You want automated responses to volatility

---

## 4. DIY Custom Solutions

### 4.1 Python Script with Email Alerts (Free)

**Technical Requirements:**
- Basic Python knowledge
- Free APIs: yfinance, FRED API, Alpha Vantage
- Cron job or Task Scheduler for automation

**What You Can Build:**
```python
# Example: Daily market check script

import yfinance as yf
import smtplib
from email.mime.text import MIMEText
import pandas as pd

# Get S&P 500 data
spy = yf.Ticker("SPY")
hist = spy.history(period="1y")
current_price = hist['Close'][-1]
ma_200 = hist['Close'].rolling(window=200).mean()[-1]

# Get VIX
vix = yf.Ticker("^VIX")
vix_price = vix.history(period="1d")['Close'][-1]

# Check conditions
alerts = []

if current_price < ma_200:
    alerts.append(f"⚠️ SPY below 200-day MA: ${current_price:.2f} < ${ma_200:.2f}")

if vix_price > 25:
    alerts.append(f"⚠️ VIX elevated: {vix_price:.2f}")

# Calculate % from recent high
recent_high = hist['Close'].max()
pct_from_high = ((current_price - recent_high) / recent_high) * 100

if pct_from_high < -10:
    alerts.append(f"🚨 SPY down {pct_from_high:.1f}% from high - Deploy cash!")

# Send email if alerts
if alerts:
    send_email(alerts)
```

**Features You Can Add:**
- Check CAPE ratio from GuruFocus (web scraping)
- Monitor FRED data via API
- Calculate custom risk score
- Track portfolio allocation drift
- Automated rebalancing suggestions

**Setup Guide:**

1. **Install Python & Libraries:**
   ```bash
   pip install yfinance pandas fredapi alpha_vantage
   ```

2. **Get Free API Keys:**
   - FRED API: [FRED API Key](https://fred.stlouisfed.org/docs/api/api_key.html)
   - Alpha Vantage: [Alpha Vantage Free Key](https://www.alphavantage.co/support/#api-key)

3. **Create Script:** (See full example in Appendix A)

4. **Schedule to Run:**
   - **Mac/Linux:** Use cron
     ```bash
     crontab -e
     # Add line: 0 9 * * 1-5 python /path/to/market_alerts.py
     # (Runs 9 AM weekdays)
     ```
   - **Windows:** Use Task Scheduler

5. **Optional: Deploy to Cloud:**
   - AWS Lambda (free tier)
   - Google Cloud Functions (free tier)
   - PythonAnywhere (free tier)

**Advantages:**
- Complete customization
- No monthly fees
- Can integrate multiple data sources
- Learning experience

**Disadvantages:**
- Requires coding knowledge
- Maintenance required
- Setup time investment

---

### 4.2 Google Sheets + Apps Script (Free)

**What You Can Build:**
- Live portfolio tracker with alerts
- Economic indicator dashboard
- Risk score calculator
- Email alerts based on formulas

**Example Setup:**

**Sheet 1: Portfolio Tracker**
```
| Symbol | Shares | Current Price | Target Price | Alert |
|--------|--------|---------------|--------------|-------|
| VTI    | 1464   | =GOOGLEFINANCE("VTI","price") | 290 | =IF(C2<D2,"🚨 BUY","✅") |
| VGT    | 415    | =GOOGLEFINANCE("VGT","price") | 650 | =IF(C3<D3,"🚨 BUY","✅") |
```

**Sheet 2: Market Indicators**
```
| Indicator | Value | Threshold | Status |
|-----------|-------|-----------|--------|
| VIX | =GOOGLEFINANCE("INDEXCBOE:VIX","price") | 25 | =IF(B2>C2,"⚠️ HIGH","✅") |
| SPY | =GOOGLEFINANCE("SPY","price") | 0.95*MAX(B2:B) | =IF(B3<C3,"🚨 DOWN 5%","✅") |
```

**Apps Script for Email Alerts:**
```javascript
function checkAlerts() {
  var sheet = SpreadsheetApp.getActiveSheet();
  var vix = sheet.getRange("B2").getValue();

  if (vix > 25) {
    MailApp.sendEmail({
      to: "your.email@gmail.com",
      subject: "🚨 VIX Alert: " + vix,
      body: "VIX has crossed above 25. Current value: " + vix
    });
  }
}

// Set up time-based trigger to run daily at 4 PM
```

**Setup Instructions:**

1. **Create Google Sheet:** [Google Sheets](https://sheets.google.com/)

2. **Use GOOGLEFINANCE Function:**
   ```
   =GOOGLEFINANCE("SPY", "price")
   =GOOGLEFINANCE("VIX", "close", TODAY()-365, TODAY())
   ```

3. **Add Apps Script:**
   - Extensions → Apps Script
   - Paste alert code
   - Set triggers (time-based, daily)

4. **Create Dashboard with Charts:**
   - Chart VIX over time
   - Chart S&P 500 vs 200-day MA
   - Risk score gauge

**Advantages:**
- No coding expertise needed
- Free Google account
- Works on any device
- Easy to share and collaborate

**Disadvantages:**
- Limited to what GOOGLEFINANCE provides
- No complex technical indicators
- Daily refresh limits

---

### 4.3 IFTTT + Webhooks (Free)

**What You Can Do:**
- Connect web services together
- Create "If This, Then That" automations
- Send SMS, emails, push notifications

**Example Automations:**

**Applet 1: VIX Spike → SMS Alert**
```
IF: RSS feed from VIX-tracking site shows VIX > 25
THEN: Send SMS to your phone
```

**Applet 2: Employment Report → Email**
```
IF: New post on BLS.gov employment page
THEN: Email summary to you
```

**Applet 3: FRED Data Update → Notification**
```
IF: FRED RSS for unemployment updates
THEN: Push notification via IFTTT app
```

**Setup:**
1. Create account: [IFTTT.com](https://ifttt.com/)
2. Browse financial applets
3. Connect services (Gmail, SMS, Push notifications)
4. Create custom applets

**Advantages:**
- No coding required
- Visual interface
- Connects 600+ services
- Free tier available

**Disadvantages:**
- Limited financial data sources
- May require premium ($3/month) for multiple applets
- Less flexible than custom scripts

---

### 4.4 Zapier + Google Sheets (Free + $20/month)

**What You Can Build:**
- Automated workflows
- Email parsing → Google Sheets
- Alert triggers based on sheet data

**Example Workflow:**
```
Trigger: Daily at 4 PM
Action 1: Get stock prices from Alpha Vantage API
Action 2: Update Google Sheet
Action 3: If SPY down 5%, send email
Action 4: If VIX > 25, send SMS
```

**Setup:**
1. Create account: [Zapier.com](https://zapier.com/)
2. Connect apps (Google Sheets, Gmail, SMS)
3. Build multi-step "Zaps"

**Free Tier:**
- 100 tasks/month (may be limiting)
- Single-step Zaps

**Paid Tier ($20/month):**
- 750 tasks/month
- Multi-step Zaps
- Premium apps

---

## 5. Alert Setup Guide by Indicator

### Critical Daily Alerts (Must Have)

| Indicator | Free Solution | Premium Alternative | Alert Trigger |
|-----------|---------------|---------------------|---------------|
| **S&P 500 -5%** | Yahoo Finance | TradingView Pro | SPY < $XXX |
| **S&P 500 -10%** | Yahoo Finance | TradingView Pro | SPY < $XXX (Deploy Phase 2) |
| **S&P 500 -15%** | Yahoo Finance | TradingView Pro | SPY < $XXX (Max deployment) |
| **VIX > 20** | Yahoo Finance | TradingView Pro | VIX crosses above 20 |
| **VIX > 30** | Yahoo Finance | TradingView Pro | VIX crosses above 30 (Deploy cash) |
| **SPY below 200-MA** | TradingView visual | TradingView Pro | SPY crosses below 200-day |

**Recommended Setup:** Use Yahoo Finance for price alerts (free, unlimited), TradingView for visual chart monitoring.

---

### Weekly Economic Alerts (Important)

| Indicator | Free Solution | Update Frequency | Alert Trigger |
|-----------|---------------|------------------|---------------|
| **Initial Jobless Claims** | FRED email | Weekly (Thursday) | Claims > 300K |
| **Unemployment Rate** | BLS email | Monthly (First Friday) | Rate > 4.9% |
| **Sahm Rule** | FRED email | Monthly | Reading > 0.50 |
| **AAII Sentiment** | AAII website | Weekly (Thursday) | Bulls > 50% or Bears > 50% |
| **Fed Balance Sheet** | FRED email | Weekly (Thursday) | Large changes (+/- 2%) |

**Recommended Setup:** Subscribe to FRED and BLS email lists (free), manually check AAII weekly.

---

### Monthly Valuation Alerts (Review)

| Indicator | Free Solution | Update Frequency | Alert Trigger |
|-----------|---------------|------------------|---------------|
| **CAPE Ratio** | Manual check | Monthly | CAPE > 45 |
| **Buffett Indicator** | Manual check | Monthly | Ratio > 250% |
| **LEI** | Conference Board email | Monthly (~20th) | 3+ months declining |
| **Margin Debt** | Manual check | Monthly | Large decline month-over-month |
| **Corporate Earnings** | Seeking Alpha / Yahoo | Quarterly | Guidance cuts, misses |

**Recommended Setup:** Calendar reminder (last day of month) to check these 5 indicators manually.

---

### Sentiment & Technical Alerts

| Indicator | Free Solution | Premium Alternative | Alert Trigger |
|-----------|---------------|---------------------|---------------|
| **Put/Call Ratio** | Manual check (CBOE) | Barchart Premier | Ratio > 1.20 or < 0.70 |
| **Market Breadth (A/D)** | MarketInOut visual | Koyfin Premium | Bearish divergence |
| **New Highs vs Lows** | Barchart free | Barchart Premier | New Lows > 100 |
| **Fear & Greed Index** | CNN website | RSS feed to email | Extreme Fear (<25) or Greed (>75) |
| **Insider Buying** | SEC Edgar / OpenInsider | GuruFocus Premium | Cluster buying in sector |

**Recommended Setup:** Daily visual check of Market Breadth and Fear & Greed Index. Weekly review of others.

---

## 6. Complete Alert Checklist

### Recommended Free Setup (30 Minutes to Configure)

**Phase 1: Yahoo Finance (10 minutes)**
- [ ] Set up 7 SPY price alerts (current, -2%, -5%, -10%, -12%, -15%, -20%)
- [ ] Set up 4 VIX alerts (20, 25, 30, 40)
- [ ] Set up 3 VGT alerts (-10%, -15%, -20%)
- [ ] Set up 2 VTI alerts (-10%, -15%)

**Phase 2: TradingView Free (5 minutes)**
- [ ] Create account
- [ ] Add SPY, VIX, VGT, VTI to watchlist
- [ ] Add 200-day MA and 50-day MA to SPY chart
- [ ] Bookmark chart for daily 30-second visual check

**Phase 3: FRED Email Alerts (10 minutes)**
- [ ] Create FRED account
- [ ] Subscribe to: UNRATE (unemployment)
- [ ] Subscribe to: SAHMREALTIME (Sahm Rule)
- [ ] Subscribe to: ICSA (jobless claims)
- [ ] Subscribe to: T10Y2Y (yield curve)

**Phase 4: Official Government Alerts (5 minutes)**
- [ ] Subscribe to BLS Employment Situation emails
- [ ] Subscribe to Conference Board LEI emails
- [ ] Subscribe to Federal Reserve press releases

**Total Time:** 30 minutes
**Total Cost:** $0/month
**Coverage:** 70-80% of critical indicators

---

### Recommended Enhanced Setup ($15/month)

All of the above, PLUS:

**TradingView Pro ($14.95/month):**
- [ ] Set up all 30 alerts as detailed in Section 2.1
- [ ] Create 3 chart layouts: (1) Daily check, (2) Breadth indicators, (3) Holdings
- [ ] Enable mobile push notifications
- [ ] Set up custom screeners for sector rotation

**Total Cost:** $14.95/month
**Coverage:** 90-95% of critical indicators
**Time Saved:** 10-15 hours/month vs manual checking

---

### Recommended Professional Setup ($50/month)

All of the above, PLUS:

**Barchart Premier ($49.99/month) OR Koyfin Premium ($29/month):**
- [ ] Market breadth alerts (advance/decline, new highs/lows)
- [ ] Put/call ratio alerts
- [ ] Insider trading activity alerts
- [ ] Options flow unusual activity

**Total Cost:** $65-85/month
**Coverage:** 100% of indicators + advanced analysis
**Best For:** $1M+ portfolios where timing is critical

---

## 7. Sample Alert Templates

### Email Alert Template (For Python Scripts)

```
Subject: 🚨 Market Alert - [INDICATOR NAME] Triggered

Date: [Current Date]
Time: [Current Time]

ALERT: [Indicator Name] has crossed [Threshold]
Current Value: [Value]
Threshold: [Threshold]
Severity: [Critical / Warning / Info]

ACTION REQUIRED:
[Specific action from DownturnRecommendation.md]

Example:
- Deploy 2% cash ($22,159) into VGT
- Review Phase 2 correction buy schedule
- Check VIX level for confirmation

CURRENT MARKET STATUS:
- S&P 500: [Price] ([% from high])
- VIX: [Level]
- 200-Day MA: SPY [Above/Below]
- Risk Score: [Calculated score]/100

PORTFOLIO IMPACT:
- Estimated portfolio value: $[Calculated]
- Estimated loss from peak: $[Amount] ([%])
- Recommended action: [Action from report]

Next Steps:
1. [Step 1]
2. [Step 2]
3. [Step 3]

Dashboard Link: [Your TradingView / Google Sheet URL]
Full Report: [Path to DownturnRecommendation.md]

---
This is an automated alert from your market monitoring system.
```

---

### SMS Alert Template (For Critical Alerts)

```
🚨 MARKET ALERT
SPY: $XXX (-10%)
VIX: XX.X (HIGH)
Action: Deploy Phase 2 ($17K VTI)
Check email for details.
```

**Character Count:** <160 (fits in single SMS)

---

### Push Notification Template (Mobile)

```
Title: 🚨 SPY Down 10%
Body: Deploy $22K into VGT per Phase 2 plan. VIX at 28.
Action: Open TradingView
```

---

### Weekly Summary Email Template

```
Subject: 📊 Weekly Market Summary - [Date Range]

MARKET OVERVIEW
- S&P 500: [Price] ([Weekly %])
- VIX: [Level] ([Change from last week])
- Status: [Above/Below] 200-day MA

KEY ECONOMIC DATA THIS WEEK
- Unemployment: [Latest %]
- Jobless Claims: [Latest number]
- Sahm Rule: [Latest reading]

RISK SCORE UPDATE
- Current Risk Score: [Score]/100
- Previous Week: [Score]/100
- Change: [+/- X points]
- Risk Level: [Low / Moderate / Elevated / High / Extreme]

ALERTS TRIGGERED THIS WEEK
- [Alert 1]
- [Alert 2]
- [Alert 3]

PORTFOLIO STATUS
- Current Value: $[Amount]
- Change This Week: $[Amount] ([%])
- Cash Position: [%]
- Allocation Drift: [None / VGT +2% / etc.]

ACTION ITEMS
- [ ] [Action 1]
- [ ] [Action 2]
- [ ] Quarterly rebalancing due: [Date]

UPCOMING EVENTS
- [Date]: FOMC Meeting
- [Date]: Employment Report
- [Date]: CPI Report

Dashboard: [Link]
```

---

## 8. Implementation Roadmap

### Week 1: Foundation (Free Alerts)

**Day 1-2: Yahoo Finance Setup**
- Create account
- Add all symbols to watchlist
- Set up 15-20 critical price alerts
- Test email delivery

**Day 3-4: TradingView Free + FRED**
- Create TradingView account
- Set up charts with moving averages
- Subscribe to FRED email alerts
- Subscribe to BLS employment alerts

**Day 5: Testing & Documentation**
- Verify all alerts working
- Document alert thresholds in spreadsheet
- Create bookmark folder with all monitoring URLs
- Set calendar reminders for monthly reviews

---

### Week 2: Enhanced Monitoring (Optional Paid)

**Day 1: Evaluate Need for Paid Solutions**
- Calculate portfolio size × 0.025% = reasonable monitoring cost
  - $1.1M portfolio → $275/year = $23/month budget
- Decide: TradingView Pro ($15) or Barchart ($50)?

**Day 2-3: Implement Paid Solution**
- Sign up for chosen service
- Configure all 30 alerts
- Set up custom dashboards
- Configure mobile notifications

**Day 4-5: Advanced Setup**
- Create backup alert system
- Set up Google Sheet tracker
- Build custom risk score calculator
- Document everything

---

### Week 3: Automation (DIY Path)

**Day 1-2: Python Script Development**
- Install Python and libraries
- Write basic price checker script
- Add email functionality
- Test with dummy data

**Day 3-4: Expand Script Features**
- Add FRED API integration
- Calculate risk score automatically
- Generate weekly summary email
- Add portfolio tracker

**Day 5: Deployment**
- Schedule script to run daily
- Set up error handling
- Create backup system
- Document code

---

### Week 4: Optimization & Testing

**Day 1: Stress Test Alert System**
- Manually trigger test alerts
- Verify email/SMS delivery
- Check mobile notifications
- Time response latency

**Day 2: Refine Thresholds**
- Review alert frequency (too many? too few?)
- Adjust thresholds based on noise level
- Prioritize critical vs nice-to-have

**Day 3: Create Alert Response Playbook**
- Document: "When X alert triggers, do Y"
- Link to specific pages in DownturnRecommendation.md
- Create quick reference checklist

**Day 4: Backup Systems**
- Set up secondary alert method (if primary fails)
- Add redundancy for critical alerts
- Test failover

**Day 5: Final Documentation**
- Write full setup guide for future reference
- Create troubleshooting guide
- Save all configurations
- Schedule first quarterly review

---

## 9. Recommended Solution by Budget

### $0/Month Budget (Time Investment: 2-3 hours setup)

**Recommended Stack:**
1. Yahoo Finance - Price alerts (unlimited)
2. TradingView Free - Visual charting (1 alert)
3. FRED - Economic data emails
4. BLS - Employment emails
5. Conference Board - LEI emails
6. Google Sheets - Portfolio tracking

**Coverage:** 70-80% of needs
**Daily Time:** 2-3 minutes visual checks
**Weekly Time:** 5-10 minutes data review
**Monthly Time:** 30 minutes deep dive

---

### $15/Month Budget (Best Value - Recommended)

**Recommended Stack:**
All of the above, PLUS:
- TradingView Pro ($14.95/month)

**Coverage:** 90-95% of needs
**Daily Time:** 1-2 minutes (automated alerts)
**Weekly Time:** 5 minutes review
**Monthly Time:** 20 minutes deep dive

**ROI Calculation:**
- Portfolio: $1.1M
- Cost: $15/month = $180/year
- If alerts help you capture ONE 5% dip: +$55,000 gain
- If alerts prevent ONE panic sell: Priceless
- **Break-even: 0.16% better timing annually**

---

### $50/Month Budget (Professional)

**Recommended Stack:**
All of the above, PLUS:
- Barchart Premier ($49.99/month) OR
- Koyfin Premium ($29) + Seeking Alpha ($19)

**Coverage:** 100% of needs + advanced features
**Daily Time:** 1 minute (highly automated)
**Weekly Time:** 3 minutes
**Monthly Time:** 15 minutes deep dive

**Best For:**
- $1M+ portfolios
- Active management strategy
- Timing is critical
- Want institutional-grade tools

---

### $0/Month + Coding Time (DIY Enthusiast)

**Recommended Stack:**
- Python script with yfinance + FRED API
- Google Sheets + Apps Script
- Automated daily emails
- Custom risk score calculator
- Portfolio drift alerts

**Time Investment:**
- Initial setup: 10-20 hours
- Maintenance: 1-2 hours/month
- Learning curve: Moderate to High

**Coverage:** 100% of needs + fully customized
**Best For:**
- Tech-savvy investors
- Enjoy coding/automation
- Want complete control
- Learning experience

---

## 10. Quick Start: 30-Minute Setup

**Can't decide? Start here. Takes 30 minutes, costs $0, covers 70% of needs.**

### Step 1: Yahoo Finance (10 min)

1. Go to [Yahoo Finance](https://finance.yahoo.com/)
2. Create free account
3. Add to watchlist: SPY, VIX, VGT, VTI, VXUS
4. Set these 10 alerts:

   **SPY Alerts:**
   - Calculate current price: $___
   - Set alert at -5%: $___ (Deploy Phase 1)
   - Set alert at -10%: $___ (Deploy Phase 2)
   - Set alert at -15%: $___ (Max deployment)

   **VIX Alerts:**
   - Alert at VIX = 20 (Caution)
   - Alert at VIX = 25 (Elevated)
   - Alert at VIX = 30 (High fear - deploy cash)

   **VGT Alerts:**
   - Current: $___
   - Alert at -10%: $___ (Monitor)
   - Alert at -15%: $___ (Buy opportunity)
   - Alert at -20%: $___ (Strong buy)

### Step 2: TradingView (5 min)

1. Go to [TradingView](https://www.tradingview.com/)
2. Create free account
3. Search "SPY"
4. Add indicators: 50-day SMA, 200-day SMA
5. Bookmark this page for daily 30-second check
6. Use your 1 free alert for: "SPY crosses below 200-day MA"

### Step 3: FRED Alerts (10 min)

1. Go to [FRED](https://fred.stlouisfed.org/)
2. Create account
3. Search and add to "My Data List":
   - UNRATE (Unemployment)
   - SAHMREALTIME (Sahm Rule)
   - ICSA (Jobless Claims)
   - T10Y2Y (Yield Curve)
4. Enable email notifications for updates

### Step 4: Manual Check Bookmarks (5 min)

1. Create browser bookmark folder: "Market Monitoring"
2. Add these bookmarks:
   - [CNN Fear & Greed](https://www.cnn.com/markets/fear-and-greed)
   - [AAII Sentiment](https://www.aaii.com/sentimentsurvey)
   - [CAPE Ratio](https://www.multpl.com/shiller-pe)
   - [Buffett Indicator](https://www.currentmarketvaluation.com/models/buffett-indicator.php)
   - [Market Breadth](https://www.marketinout.com/chart/market.php?breadth=advance-decline-line)
3. Check these weekly (set calendar reminder: Monday 9 AM)

**Done! You now have:**
- ✅ Automated price alerts (email)
- ✅ Visual chart monitoring (bookmarked)
- ✅ Economic data alerts (FRED emails)
- ✅ Weekly manual check routine (bookmarks)

---

## 11. Troubleshooting Common Issues

### Problem: Too Many Alerts (Alert Fatigue)

**Solution:**
- Reduce sensitivity (wider price thresholds)
- Use alert groups: Critical / Important / Monitoring
- Only enable critical alerts for email/SMS
- Use less urgent alerts for weekly summary

**Example:**
- Critical (Email + SMS): SPY -10%, VIX > 30
- Important (Email only): SPY -5%, VIX > 20
- Monitoring (Dashboard only): Daily price changes

---

### Problem: Missing Important Alerts

**Solution:**
- Add redundancy (2 systems for critical alerts)
- Check spam folder for FRED/BLS emails
- Verify email address correct in all systems
- Set up backup SMS alerts for critical triggers
- Test alerts weekly with dummy triggers

---

### Problem: Alert Delays

**Solution:**
- Use real-time data sources (not delayed 15-20 min)
- TradingView/Yahoo use real-time data (good)
- Google Finance may be delayed (check)
- Consider paid plan for instant delivery
- Set alerts slightly ahead (e.g., -4.5% instead of -5%)

---

### Problem: False Alerts (Intraday Volatility)

**Solution:**
- Use daily closing prices (not intraday)
- Set alerts based on "close crosses" not "price touches"
- Add confirmation criteria (e.g., "sustained for 1 hour")
- Ignore first alert, wait for second confirmation
- Use weekly/monthly timeframes for valuation alerts

---

### Problem: Script Stopped Working

**Solution:**
- Check API rate limits (most free APIs: 5-25 calls/minute)
- Verify API keys still valid
- Check for library updates needed
- Review error logs
- Add error handling with email notification
- Set up monitoring for the monitor (meta-alert)

---

## 12. Advanced Alert Strategies

### Strategy 1: Tiered Alert System

**Level 1: Awareness (Daily Visual Check)**
- TradingView dashboard
- 30 seconds each morning
- Just awareness, no action

**Level 2: Preparation (Email Alerts)**
- SPY -5%, VIX 20-25
- Review Phase 2 buy schedule
- Prepare trades but don't execute

**Level 3: Action (SMS + Email)**
- SPY -10%, VIX > 30
- Execute planned trades
- Deploy cash per schedule

**Level 4: Emergency (Phone Call)**
- SPY -20%, VIX > 50
- Market crash conditions
- Implement crisis protocol

---

### Strategy 2: Confirmation Required

**Never act on single alert. Require 2-3 confirmations:**

**Example: "Deploy Cash" Signal**
Requires ALL of:
1. SPY down 10% from high
2. VIX above 25
3. Market breadth weak (A/D line declining)

**Example: "Go Defensive" Signal**
Requires ANY 2 of:
1. Sahm Rule triggers (0.50+)
2. SPY breaks below 200-day MA
3. Unemployment rises to 5.0%
4. LEI declining 3+ months

---

### Strategy 3: Gradient Response

**Don't go 0-100. Use graduated response:**

**Risk Score: 60-65 (Current)**
- Action: Maintain 85% equity, 5% cash, 10% bonds
- Monitoring: Weekly checks

**Risk Score: 66-70**
- Action: Reduce to 80% equity, 10% cash, 10% bonds
- Monitoring: Twice weekly checks

**Risk Score: 71-75**
- Action: Reduce to 70% equity, 15% cash, 15% bonds
- Monitoring: Daily checks

**Risk Score: 76-80**
- Action: Reduce to 60% equity, 20% cash, 20% bonds
- Monitoring: Intraday checks

**Risk Score: 80+**
- Action: Reduce to 40% equity, 30% cash, 30% bonds
- Monitoring: Real-time monitoring

---

### Strategy 4: Time-Based Confirmation

**Avoid reacting to single-day moves:**

**1-Day Move:** Awareness only
**3-Day Move:** Prepare trades
**5-Day Move:** Execute partial position
**10-Day Move:** Execute full position

**Example:**
- Day 1: SPY -5% → Note it
- Day 3: SPY still -5% → Review buy list
- Day 5: SPY still -5% → Deploy 50% of planned cash
- Day 10: SPY still -5% → Deploy remaining cash

---

## 13. Final Recommendations

### Best Free Setup (Recommended for Most)

**Tools:**
1. Yahoo Finance - Price alerts
2. TradingView Free - Visual charting
3. FRED - Economic alerts
4. Manual monthly review - Valuation metrics

**Time Required:**
- Setup: 30 minutes one-time
- Daily: 2-3 minutes
- Weekly: 10 minutes
- Monthly: 30 minutes

**Coverage:** 70-80%
**Cost:** $0

---

### Best Value Setup (Recommended for $1M+ Portfolios)

**Tools:**
1. Yahoo Finance - Backup alerts
2. TradingView Pro - Primary alerts + charting
3. FRED - Economic data
4. Manual monthly review

**Time Required:**
- Setup: 1-2 hours one-time
- Daily: 1-2 minutes
- Weekly: 5 minutes
- Monthly: 20 minutes

**Coverage:** 90-95%
**Cost:** $15/month
**ROI:** High (prevents one mistake = pays for years)

---

### Best DIY Setup (For Programmers)

**Tools:**
1. Python script with yfinance + FRED API
2. Google Sheets with Apps Script
3. Automated daily emails
4. Custom risk calculator

**Time Required:**
- Setup: 10-20 hours one-time
- Maintenance: 1-2 hours/month
- Daily: 0 minutes (automated)
- Monthly: 15 minutes review

**Coverage:** 100%
**Cost:** $0 (+ time investment)
**Benefit:** Complete customization + learning

---

## 14. Next Steps

**Week 1:**
- [ ] Complete 30-minute quick start setup
- [ ] Verify all alerts working
- [ ] Create bookmark folder
- [ ] Set calendar reminders

**Week 2:**
- [ ] Decide if upgrading to TradingView Pro ($15)
- [ ] Fine-tune alert thresholds
- [ ] Create alert response playbook
- [ ] Link alerts to DownturnRecommendation.md pages

**Week 3:**
- [ ] Test full system with paper trading
- [ ] Refine based on noise/signal ratio
- [ ] Add backup systems for critical alerts
- [ ] Document everything

**Week 4:**
- [ ] Live monitoring begins
- [ ] Weekly review routine established
- [ ] Quarterly deep dive scheduled
- [ ] System is running smoothly

---

## Appendix A: Full Python Script Example

```python
#!/usr/bin/env python3
"""
Market Alert System
Monitors key indicators from EvaluatingDownturns.md and sends email alerts
Run daily via cron: 0 16 * * 1-5 (4 PM weekdays)
"""

import yfinance as yf
import pandas as pd
from fredapi import Fred
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart
from datetime import datetime, timedelta
import os

# Configuration
FRED_API_KEY = os.environ.get('FRED_API_KEY', 'your_api_key_here')
EMAIL_FROM = 'your_email@gmail.com'
EMAIL_TO = 'your_email@gmail.com'
EMAIL_PASSWORD = os.environ.get('EMAIL_PASSWORD', 'your_app_password')

# Alert thresholds
THRESHOLDS = {
    'spy_decline_5pct': 0.95,
    'spy_decline_10pct': 0.90,
    'spy_decline_15pct': 0.85,
    'vix_caution': 20,
    'vix_elevated': 25,
    'vix_high': 30,
    'unemployment_trigger': 4.9,
    'sahm_rule_trigger': 0.50
}

def get_market_data():
    """Fetch current market data"""
    try:
        # S&P 500
        spy = yf.Ticker("SPY")
        spy_hist = spy.history(period="1y")
        spy_current = spy_hist['Close'][-1]
        spy_ma_200 = spy_hist['Close'].rolling(window=200).mean()[-1]
        spy_high_52w = spy_hist['High'].max()
        spy_pct_from_high = ((spy_current - spy_high_52w) / spy_high_52w)

        # VIX
        vix = yf.Ticker("^VIX")
        vix_current = vix.history(period="1d")['Close'][-1]

        # Your holdings
        vgt = yf.Ticker("VGT").history(period="1d")['Close'][-1]
        vti = yf.Ticker("VTI").history(period="1d")['Close'][-1]

        return {
            'spy_current': spy_current,
            'spy_ma_200': spy_ma_200,
            'spy_pct_from_high': spy_pct_from_high,
            'vix_current': vix_current,
            'vgt_current': vgt,
            'vti_current': vti,
            'timestamp': datetime.now()
        }
    except Exception as e:
        print(f"Error fetching market data: {e}")
        return None

def get_economic_data():
    """Fetch FRED economic data"""
    try:
        fred = Fred(api_key=FRED_API_KEY)

        # Get latest readings
        unemployment = fred.get_series('UNRATE').iloc[-1]
        sahm_rule = fred.get_series('SAHMREALTIME').iloc[-1]
        yield_curve = fred.get_series('T10Y2Y').iloc[-1]

        return {
            'unemployment': unemployment,
            'sahm_rule': sahm_rule,
            'yield_curve': yield_curve
        }
    except Exception as e:
        print(f"Error fetching FRED data: {e}")
        return None

def calculate_risk_score(market_data, economic_data):
    """Calculate risk score based on indicators"""
    score = 0
    alerts = []

    # Valuation indicators (simplified)
    # In production, you'd scrape CAPE and Buffett Indicator

    # Market conditions
    if market_data['spy_pct_from_high'] < -0.05:
        score += 10
        alerts.append(f"📉 SPY down {market_data['spy_pct_from_high']*100:.1f}% from high")

    if market_data['spy_current'] < market_data['spy_ma_200']:
        score += 15
        alerts.append("⚠️ SPY below 200-day MA")

    if market_data['vix_current'] > THRESHOLDS['vix_high']:
        score += 20
        alerts.append(f"🚨 VIX elevated at {market_data['vix_current']:.1f}")
    elif market_data['vix_current'] > THRESHOLDS['vix_elevated']:
        score += 10
        alerts.append(f"⚠️ VIX at {market_data['vix_current']:.1f}")

    # Economic indicators
    if economic_data['unemployment'] > THRESHOLDS['unemployment_trigger']:
        score += 25
        alerts.append(f"🚨 Unemployment at {economic_data['unemployment']:.1f}%")

    if economic_data['sahm_rule'] > THRESHOLDS['sahm_rule_trigger']:
        score += 30
        alerts.append(f"🚨 Sahm Rule TRIGGERED at {economic_data['sahm_rule']:.2f}")

    if economic_data['yield_curve'] < 0:
        score += 15
        alerts.append(f"⚠️ Yield curve inverted ({economic_data['yield_curve']:.2f}%)")

    return score, alerts

def generate_action_items(market_data, risk_score):
    """Generate specific action items based on current conditions"""
    actions = []

    # From DownturnRecommendation.md Phase 2
    if market_data['spy_pct_from_high'] <= -0.10:
        actions.append("🎯 DEPLOY PHASE 2: Buy $22,159 VGT (10% decline reached)")
    elif market_data['spy_pct_from_high'] <= -0.05:
        actions.append("⏰ PREPARE: 5% decline - review Phase 2 buy schedule")

    if market_data['spy_pct_from_high'] <= -0.12:
        actions.append("🎯 DEPLOY: Buy $16,619 VTI (12% decline)")

    if market_data['spy_pct_from_high'] <= -0.15:
        actions.append("🎯 MAX DEPLOY: Buy $16,619 VGT (15% decline - maximum)")

    if market_data['vix_current'] > 30:
        actions.append("📊 MONITOR: VIX > 30 - consider volatility trades")

    if risk_score > 75:
        actions.append("🛡️ GO DEFENSIVE: Risk score > 75 - increase cash to 20%")

    return actions

def send_email_alert(subject, body):
    """Send email alert"""
    try:
        msg = MIMEMultipart('alternative')
        msg['Subject'] = subject
        msg['From'] = EMAIL_FROM
        msg['To'] = EMAIL_TO

        # Add HTML formatting
        html = f"""
        <html>
          <body style="font-family: Arial, sans-serif;">
            <h2 style="color: #d32f2f;">{subject}</h2>
            <pre style="background-color: #f5f5f5; padding: 15px; border-radius: 5px;">
{body}
            </pre>
          </body>
        </html>
        """

        part = MIMEText(html, 'html')
        msg.attach(part)

        # Send via Gmail SMTP
        server = smtplib.SMTP_SSL('smtp.gmail.com', 465)
        server.login(EMAIL_FROM, EMAIL_PASSWORD)
        server.sendmail(EMAIL_FROM, EMAIL_TO, msg.as_string())
        server.quit()

        print(f"Alert sent: {subject}")
    except Exception as e:
        print(f"Error sending email: {e}")

def main():
    """Main execution"""
    print(f"Running market alert check at {datetime.now()}")

    # Fetch data
    market_data = get_market_data()
    economic_data = get_economic_data()

    if not market_data or not economic_data:
        print("Failed to fetch data, exiting")
        return

    # Calculate risk score
    risk_score, alerts = calculate_risk_score(market_data, economic_data)

    # Generate actions
    actions = generate_action_items(market_data, risk_score)

    # Determine if alert needed
    if len(alerts) > 0 or risk_score > 70:
        # Build email body
        body = f"""
📊 MARKET ALERT SYSTEM
Generated: {datetime.now().strftime('%Y-%m-%d %I:%M %p')}

🚨 ALERTS TRIGGERED
{'─' * 50}
{chr(10).join(alerts) if alerts else 'None'}

📈 CURRENT MARKET STATUS
{'─' * 50}
S&P 500 (SPY):    ${market_data['spy_current']:.2f} ({market_data['spy_pct_from_high']*100:+.1f}% from high)
200-Day MA:       ${market_data['spy_ma_200']:.2f}
Status:           {'🔴 BELOW' if market_data['spy_current'] < market_data['spy_ma_200'] else '🟢 ABOVE'} 200-day MA

VIX:              {market_data['vix_current']:.2f}
Unemployment:     {economic_data['unemployment']:.1f}%
Sahm Rule:        {economic_data['sahm_rule']:.2f}
Yield Curve:      {economic_data['yield_curve']:.2f}%

🎯 RISK SCORE
{'─' * 50}
Current Score:    {risk_score}/100
Risk Level:       {'🟢 Low' if risk_score < 40 else '🟡 Moderate' if risk_score < 60 else '🟠 Elevated' if risk_score < 75 else '🔴 HIGH' if risk_score < 90 else '🚨 EXTREME'}

{'✅ ACTION ITEMS' if actions else '📋 NO IMMEDIATE ACTION REQUIRED'}
{'─' * 50}
{chr(10).join(actions) if actions else 'Continue monitoring daily.'}

📊 YOUR HOLDINGS
{'─' * 50}
VGT (Tech):       ${market_data['vgt_current']:.2f}
VTI (Core):       ${market_data['vti_current']:.2f}

🔗 QUICK LINKS
{'─' * 50}
TradingView Dashboard: [Your saved layout URL]
Risk Report: /Users/spyle/projects/personal/invest-ai/report/EvaluatingDownturns.md
Action Plan: /Users/spyle/projects/personal/invest-ai/report/DownturnRecommendation.md

─────────────────────────────────────────────────
This is an automated alert from your market monitoring system.
Next check: {(datetime.now() + timedelta(days=1)).strftime('%Y-%m-%d 4:00 PM')}
        """

        # Send email
        subject = f"🚨 Market Alert - Risk Score: {risk_score}/100"
        if market_data['spy_pct_from_high'] <= -0.10:
            subject = "🚨 URGENT: SPY Down 10% - DEPLOY CASH"
        elif len(actions) > 0:
            subject = f"⚠️ Market Alert - {len(actions)} Action Items"

        send_email_alert(subject, body)
    else:
        print(f"No alerts triggered. Risk score: {risk_score}/100")

if __name__ == "__main__":
    main()
```

**Setup Instructions:**

1. **Install requirements:**
   ```bash
   pip install yfinance pandas fredapi
   ```

2. **Set environment variables:**
   ```bash
   export FRED_API_KEY="your_fred_api_key"
   export EMAIL_PASSWORD="your_gmail_app_password"
   ```

3. **Test manually:**
   ```bash
   python market_alerts.py
   ```

4. **Schedule with cron (Mac/Linux):**
   ```bash
   crontab -e
   # Add: 0 16 * * 1-5 /usr/bin/python3 /path/to/market_alerts.py
   ```

5. **Schedule with Task Scheduler (Windows):**
   - Open Task Scheduler
   - Create Basic Task
   - Trigger: Daily at 4:00 PM, weekdays only
   - Action: Start program → python.exe
   - Arguments: "C:\path\to\market_alerts.py"

---

## Appendix B: Google Sheets Template

**Download Template:** [Google Sheets Market Monitor](https://docs.google.com/spreadsheets/d/...)

**Sheets included:**
1. Dashboard - Visual overview
2. Portfolio Tracker - Your holdings with alerts
3. Market Indicators - All key metrics
4. Risk Score Calculator - Automated scoring
5. Alert Log - History of all alerts
6. Action Checklist - What to do when alerts trigger

**Apps Script included for:**
- Daily email summary
- Threshold alerts
- Portfolio drift warnings

---

**END OF REPORT**

**Next Steps:**
1. Complete 30-minute quick start setup
2. Test all alerts for 1 week
3. Decide on upgrade to paid solution (if needed)
4. Document your system
5. Set quarterly review reminder

**Remember:** The best alert system is the one you'll actually use. Start simple, then enhance over time.
