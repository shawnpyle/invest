# Financial Organization Connector Options

Evaluation of Plaid alternatives for a personal finance dashboard covering:
Vanguard (investments), Empower 401k, Optum HSA, Ally Bank, local credit union.

---

## Competitor Comparison

| Provider | Free Tier | Investment Accounts | Bank Accounts | US Coverage | Personal Use? |
|----------|-----------|--------------------|--------------------|-------------|---------------|
| **Teller** | ✅ 100 connections | ❌ No Vanguard/Empower | ✅ Major banks | Partial | ✅ Yes |
| **MX** | ❌ | ✅ | ✅ | Good | ❌ Enterprise only |
| **Finicity (Mastercard)** | ❌ | ✅ | ✅ | Good | ❌ Enterprise only |
| **Yodlee** | Sandbox only | ✅ 20,000+ institutions | ✅ | Excellent | ❌ Enterprise pricing |
| **Akoya** | Sandbox only | ✅ (investments product) | ✅ | Good | ⚠️ Unknown production cost |
| **Plaid** | Sandbox only | ✅ | ✅ | Excellent | ❌ Business-tier pricing |
| **Flinks** | ❌ | Unknown | ✅ | Canada-first | ❌ |
| **TrueLayer** | ❌ | ❌ | ✅ | Europe only | ❌ |
| **GoCardless** | ❌ | ❌ | ✅ Business | Europe only | ❌ |

---

## Key Finding

**No single aggregator covers investment accounts (Vanguard, Empower, Optum) cheaply for personal use.**

Every provider with investment account coverage is enterprise-priced (Yodlee, MX, Finicity, Plaid).
Teller — the only provider with a genuinely free personal tier — does not support Vanguard, Empower, Ally, or Optum.

---

## Provider Notes

### Teller
- **Free dev tier:** 100 live connections, no expiry
- **Production:** $0.10/call (balance), $0.30/enrollment/month (transactions), $1.50/account (verify)
- **Investment accounts:** Not supported
- **Best for:** Checking/savings accounts at major US banks and credit unions
- **Verdict:** Best free option for banking only

### Akoya
- **Ownership:** Co-owned by Fidelity, Bank of America, Capital One, JPMorgan, Wells Fargo, others
- **Products:** Balances, Transactions, Accounts & Investments, Statements
- **Free sandbox:** Yes — self-service, unlimited testing
- **Production:** Unlisted — requires sales contact. Setup fee may apply.
- **Onboarding:** Cumbersome legal/security review required
- **Verdict:** Most likely to cover Vanguard (Fidelity co-ownership). Worth testing sandbox first.

### Yodlee (Envestnet)
- **Coverage:** 20,000+ global institutions, includes brokerages and investment accounts
- **Developer sandbox:** Free
- **Production:** Enterprise pricing (~$500-2k+/month) — not viable for personal use
- **Verdict:** Most complete data, wrong price point for individuals

### MX
- **Data quality:** Highest-rated for data cleanliness and categorization per client reviews
- **Investment accounts:** Yes
- **Pricing:** Enterprise only, no public pricing
- **Verdict:** Enterprise B2B. Not accessible for individuals.

### Finicity (Mastercard Open Banking)
- **Coverage:** Broad US, investment accounts supported
- **Pricing:** Enterprise, redirects to Mastercard sales
- **Verdict:** Enterprise B2B. Not accessible for individuals.

### Flinks / TrueLayer / GoCardless
- Wrong geography (Canada / Europe). Not applicable.

---

## Recommended Approach: Zero-Cost Hybrid

Split by account type instead of using one expensive aggregator:

| Account | Method | Cost |
|---------|--------|------|
| Vanguard (4 accounts) | CSV share counts × live ETF prices (Finnhub free API) | **$0** |
| Ally Bank | Teller free tier | **$0** |
| Local credit union | Teller free tier | **$0** |
| Empower 401k | Playwright browser scraper (session-save, ~quarterly re-auth) | **$0** |
| Optum HSA | Playwright browser scraper | **$0** |
| Expenses | Teller transactions from Ally bank feed | **$0** |

**Total: $0/month**

**Tradeoff:** Playwright scrapers for Empower and Optum require one manual re-login every 30-90 days when browser sessions expire. No CSV download needed — just click through the 2FA prompt once.

---

## If a Single Aggregator Is Required

**Akoya** is the most viable path:
1. Sign up for free Akoya sandbox
2. Verify Vanguard + Empower are actually covered in their institution list
3. Request production pricing quote
4. Decide based on quote

Akoya's bank ownership (Fidelity et al.) makes it the most likely to have stable investment account coverage and the most aligned incentives for data accuracy. The legal/security onboarding is the main friction.

---

## Decision

**Use the zero-cost hybrid.** Teller for Ally + credit union, CSV + Finnhub for Vanguard, Playwright for Empower/Optum. All tooling already exists in this repo (`src/plaid_setup.rb` → replace with `src/teller_setup.rb`).

Revisit Akoya only if Playwright proves too fragile for Empower or Optum in practice.
