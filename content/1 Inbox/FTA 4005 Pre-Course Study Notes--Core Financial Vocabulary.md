## Learning Objectives

**1. Core Financial Vocabulary (Pre-Course Primer).**

Before diving into code, familiarize yourself with the variables you will frequently see as features (X) and targets (Y) in financial datasets:
- OHLCV Data. Open, High, Low, Close, and Volume—the standard daily metrics for stock market data. Adjusted Close is the most important price column because it accounts for stock splits and dividends.
- Returns vs. Prices. Raw stock prices are non-stationary (they trend upward over time), which violates regression assumptions. Analysts almost always convert prices into daily percentage returns (Rₜ = (Pₜ − Pₜ₋₁) / Pₜ₋₁) or log returns (rₜ = ln(Pₜ / Pₜ₋₁)).
- Volatility. In statistics, this is simply the standard deviation of returns. In finance, it represents risk.
- Fundamental Ratios. Metrics derived from company financial statements used to predict stock performance or default risk (e.g., P/E Ratio [Price-to-Earnings], Debt-to-Equity, ROE [Return on Equity]).
- ---
**AI-generated quiz questions and answers:**

Here is a set of self-assessment quiz questions (with answers tucked into a separate key below so you can test yourself first), followed by a couple of hands-on Python exercises to lock in the intuition.

---
### Part 1: Concept & Vocabulary Quiz

**1. OHLCV Integrity**  
Suppose you inspect a single row of daily OHLCV data for a stock and see: `Open: 102.50, High: 104.00, Low: 103.10, Close: 103.80`. Why does this row indicate a data-cleaning error?

MY ANSWER:
- First, what is OHLCV? These initials are key terms used in trading financial assets, or securities, such as stocks, bonds, and options. The initials stand for Open, High, Low, Closing, and Volume (prices and number of shares sold). Evidence of a data error are that the Low is higher than the Open price. Since the Open price is lower, it should be listed as the Low.

**2. Prices vs. Returns in Modeling**  
You want to train a linear regression model to predict whether Tech stocks move together with Energy stocks. Why should you feed **daily returns** into the regression rather than **raw closing prices**?

MY ANSWER:
- First, what are Prices and Returns?
- Prices are raw values from securities transactions. They tend to drift upward rather than remain stable. Therefore they violate assumptions used for regression variables, which assume stable mean and variation.
- Returns are normalized to remove the scale, to maintain a stable mean with a more constant variance--all of which better fit the assumptions of regression models.

**3. Simple Returns vs. Log Returns**  
Which return calculation is **additive across time** (so summing daily returns over 20 days gives the exact 20-day return), and which is **additive across assets** (so taking a weighted average across 5 stocks gives the exact portfolio return)?

MY ANSWER:
- First, what are Simple Returns and Log Returns, and what is the difference between additive (aggregating) across time and additive (aggregating) across assets?
- Simple Returns are simple ratios (price change over time / most recent price). Simple Returns are additive over assets (for multiple assets over the same period of time).
- Log Returns are the natural logarithm of a ratio (latest price / earlier price). Log Returns are additive over time (for a single asset).

**4. Annualizing Volatility**  
A stock’s daily log returns have a standard deviation of `0.02` (2%). Using the standard convention of 252 trading days per year, write out the expression to calculate its **annualized volatility** (and estimate the approximate percentage).

**5. Volatility Behavior**  
In financial time series, daily returns themselves show almost zero autocorrelation from one day to the next. However, **squared returns** (\(r_{t}^{2}\)) show strong positive autocorrelation. What empirical market phenomenon does this represent?

**6. Fundamental Ratios & Look-Ahead Bias**  
Company XYZ’s fiscal Q3 ends on **September 30**, and it files its Q3 financial report with the SEC on **November 4**. If you are building a backtest on daily price data, on which date should Company XYZ’s new Q3 P/E and ROE ratios become visible to your algorithm, and why?

**7. Interpreting Valuation & Leverage**  
Why is it misleading to compare a software company’s **Debt-to-Equity (D/E)** ratio directly against a large commercial bank’s D/E ratio without sector adjustment?

---

### Part 2: Answer Key

1. **Invalid OHLC relationship:** The `Low` (`103.10`) is higher than the `Open` (`102.50`). By definition, the `Low` must be less than or equal to every other price in that bar (\(\text{Low} \le \min(\text{Open}, \text{Close}) \le \max(\text{Open}, \text{Close}) \le \text{High}\)).
2. **Stationarity & Spurious Correlation:** Raw prices drift over time (non-stationary mean and variance), which causes standard regressions to find fake correlations between unrelated upward-trending assets. Returns fluctuate around a stable mean near zero (stationary) and normalize price differences onto a comparable percentage scale.
3. **Log returns** are additive across time (\(r_1 + r_2 + \dots + r_n\)); **simple returns** are additive across assets in a weighted portfolio (\(\sum w_i R_i\)).
4. **\(\sigma_{\text{annual}} = 0.02 \times \sqrt{252}\):** Since \(\sqrt{252} \approx 15.87\), the annualized volatility is roughly **31.75%**.
5. **Volatility clustering:** Large price swings (positive or negative) tend to be followed by more large price swings, and calm periods tend to cluster together.
6. **November 4 (the filing/announcement date):** Using September 30 introduces **look-ahead bias**, because investors on October 15 had no way of knowing the financial numbers that hadn't been published yet.
7. **Capital structure differences by sector:** Banks borrow money (deposits and debt) as their core raw material to make loans, so they naturally operate with much higher D/E ratios than asset-light software companies.

---

### Part 3: Hands-On Learning Exercises in Python

Since you already have `yfinance` and Pandas handy, these three quick coding drills connect the vocabulary directly to real data:

Exercise 1: Build an Automated OHLCV "Sanity Checker"

Download 1 year of data for `NVDA` or `TSLA` and write a boolean Pandas filter to verify that zero rows violate OHLC rules:

- Check that `High >= df[['Open', 'Close']].max(axis=1)`
- Check that `Low <= df[['Open', 'Close']].min(axis=1)`
- Check that `Volume >= 0` and there are no missing (`NaN`) prices.

Exercise 2: Compare Simple vs. Log Return Drift

Using `SPY` over a 5-year period (`period='5y'`):

1. Compute both `Simple_Return` (`.pct_change()`) and `Log_Return` (`np.log(close / close.shift(1))`).
2. Calculate the absolute difference between them on every day: `(df['Simple_Return'] - df['Log_Return']).abs()`.
3. Find the **top 5 dates** where the gap between simple and log returns was largest. _(Hint: Look at what happened in the market on those specific dates—big crashes or rallies cause the two formulas to diverge!)_

Exercise 3: Cross-Sector Fundamental Mini-Table

Loop over `['AAPL', 'MSFT', 'JPM', 'CAT', 'COST']`, pull `trailingPE`, `returnOnEquity`, `debtToEquity`, and `profitMargins` from `yf.Ticker(t).info`, store them in a DataFrame, and rank the companies from lowest to highest P/E. Notice how `JPM` (financials) and `COST` (retail) stand apart from `AAPL` and `MSFT` (tech).

Would you like to:

- **Write the Python solutions** for Exercises 1–3 together
- Take a second quiz covering **Pandas time-series methods** (`.shift()`, `.rolling()`, `.resample()`, and `merge_asof()`)
- Explore **statistical exercises** using your 12-ticker basket (such as testing for fat tails or plotting volatility clustering)
