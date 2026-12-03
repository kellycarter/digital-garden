Based on Google Gemini recommendations and study guide (see )
# How to Prepare for FTA 4005 (from Google Gemini AI)
(Text below is converted from MS Word format to Markdown, with minor differences)

With a strong programming background and intermediate statistics knowledge, your primary focus should be on learning core financial domain concepts and how standard statistical models translate into business decisions.
Below is a study guide mapping the financial concepts you need to know for each module, paired with brief tutorials on how the math applies to finance.
________________________________________
**1. Core Financial Vocabulary (Pre-Course Primer).**

Before diving into code, familiarize yourself with the variables you will frequently see as features (X) and targets (Y) in financial datasets:
- OHLCV Data. Open, High, Low, Close, and Volume—the standard daily metrics for stock market data. Adjusted Close is the most important price column because it accounts for stock splits and dividends.
- Returns vs. Prices. Raw stock prices are non-stationary (they trend upward over time), which violates regression assumptions. Analysts almost always convert prices into daily percentage returns (Rₜ = (Pₜ − Pₜ₋₁) / Pₜ₋₁) or log returns (rₜ = ln(Pₜ / Pₜ₋₁)).
- Volatility. In statistics, this is simply the standard deviation of returns. In finance, it represents risk.
- Fundamental Ratios. Metrics derived from company financial statements used to predict stock performance or default risk (e.g., P/E Ratio [Price-to-Earnings], Debt-to-Equity, ROE [Return on Equity]).
________________________________________
**2. Module-by-Module Study Guide & Mini-Tutorials.**

**Module 1 & 2: Python Basics, Data Visualization, and Stock Analysis**
- What to study. Time-series manipulation in pandas (`.shift(), .pct_change(), .rolling()`), candlestick charts, and moving averages.
- Mini-Tutorial: Moving Averages & Risk-Return.
	- Simple Moving Average (SMA). A rolling mean used to smooth out noise and spot trends. A common trading signal is the Golden Cross, where a short-term SMA (e.g., 50-day) crosses above a long-term SMA (e.g., 200-day).
	- Sharpe Ratio. A foundational metric used to evaluate an investment's return relative to its risk:
		- Sharpe Ratio = (Rₚ − R𝒻) / σₚ
		- (Where Rₚ is portfolio return, R𝒻 is the risk-free rate like a U.S. Treasury bond, and σₚ is the portfolio's standard deviation).

**Module 3: Simple and Multiple Linear Regression**
- What to study. How regression coefficients are interpreted as financial risk factors—specifically the Capital Asset Pricing Model (CAPM) and Fama-French Factor Models.
- Mini-Tutorial: Alpha (α) and Beta (β). In finance, running a simple linear regression of a stock's excess return (Y) against the overall market's excess return (X, such as the S&P 500) gives you the CAPM equation:
	- R_stock − R𝒻 = α + β(R_market − R𝒻) + ε
	- Beta (β - Slope). Measures systemic risk. If β = 1.2, the stock tends to move 20% more than the market in either direction.
	- Alpha (α - Intercept). Represents the "excess return" or value added by a fund manager beyond what market exposure explains.

**Module 4: Logistic Regression (Classification)**
- What to study. Credit scoring, loan default prediction, fraud detection, and asymmetric error costs.
- Mini-Tutorial: Business Context of Confusion Matrices. In FinTech, binary classification often predicts whether a borrower will default (Y = 1) or pay back a loan (Y = 0).
	- Asymmetric Costs. A False Negative (predicting a borrower will pay, but they default) costs the lender the entire principal of the loan. A False Positive (denying a good borrower) only costs the lender the missed interest profit.
	- Decision Thresholds. Because of this asymmetry, you rarely leave the classification probability threshold at the default 0.50. You tune it based on the business's risk tolerance.

**Module 5: LASSO and Cross-Validation**
- What to study. Multicollinearity in financial ratios, feature selection via L1 regularization, and time-series data leakage.
- Mini-Tutorial: Handling High-Dimensional Financial Data.
	- Why LASSO? Financial statements contain dozens of correlated metrics (e.g., Gross Margin, Operating Margin, Net Margin). LASSO shrinks the coefficients of redundant variables to zero, leaving only the strongest predictors.
	- Cross-Validation Pitfall. Never use standard randomized K-Fold cross-validation on time-series stock data. Randomly shuffling dates lets the model train on future data to predict the past (look-ahead bias). Always use a chronological train/test split or rolling-window validation.

**Module 6: Decision Trees**
- What to study. Non-linear relationships in credit underwriting and rule-based interpretability for financial regulations.
- Mini-Tutorial: Explainability in Finance.
	- Financial ratios often have non-linear thresholds (e.g., a Debt-to-Income ratio above 43% triggers strict mortgage rules). Decision trees capture these step-changes naturally.
	- Regulatory Advantage. Laws like the Equal Credit Opportunity Act require lenders to give specific reasons when denying credit. A single decision tree provides clear "if-then" rules that satisfy compliance auditors better than a black-box neural network.
________________________________________
**3. Recommended Pre-Course Prep Plan**
- Skim ISLP Chapters 2, 3, 4, 6, and 8. Since you already know Python and intermediate stats, focus mainly on the Python Labs at the end of those chapters in An Introduction to Statistical Learning to see how statsmodels and scikit-learn are styled in the book.
- Practice with `yfinance`. Write a quick script to pull historical stock data using the yfinance library, calculate daily returns, and plot a 20-day rolling volatility chart.
- Review Financial Statements (High Level). Spend 30 minutes reviewing what an Income Statement (revenue, expenses, net income) and a Balance Sheet (assets, liabilities, equity) represent so the column names in Module 7's project make intuitive sense.
---
---
---
## NOTES (from Google Gemini): Core Financial Vocabulary
### OHLCV

**OHLCV** stands for **Open, High, Low, Close, and Volume**, a standard format for summarizing trading activity over a fixed time interval (such as one minute, one hour, or one day). It is widely used in technical analysis, charting, and algorithmic trading across stocks, cryptocurrencies, futures, and forex. [[1](https://en.wikipedia.org/wiki/Open-high-low-close_chart), [2](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/), [3](https://docs.amberdata.io/data-dictionary/market/ohlcv), [4](https://blog.itick.org/en/market-data/what-is-ohlcv-data)]

**The Five Fields**

- **Open:** The first traded price during the time interval. [[1](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/), [2](https://docs.amberdata.io/data-dictionary/market/ohlcv)]

- **High:** The highest traded price reached during the interval. [[1](https://docs.amberdata.io/data-dictionary/market/ohlcv), [2](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/)]

- **Low:** The lowest traded price reached during the interval. [[1](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/), [2](https://docs.amberdata.io/data-dictionary/market/ohlcv)]

- **Close:** The last traded price during the interval. [[1](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/), [2](https://docs.amberdata.io/data-dictionary/market/ohlcv)]

- **Volume:** The total quantity (shares, contracts, or units) traded during the interval. [[1](https://www.youtube.com/watch?v=hl2td7wlCWA), [2](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/), [3](https://docs.amberdata.io/data-dictionary/market/ohlcv)]

**Key Details & Usage**

- **Visualization:** Each OHLCV row maps to a single bar on an [Open-high-low-close chart](https://en.wikipedia.org/wiki/Open-high-low-close_chart) or a Japanese candlestick chart, often paired with volume bars below. [[1](https://en.wikipedia.org/wiki/Open-high-low-close_chart), [2](https://docs.amberdata.io/data-dictionary/market/ohlcv)]

- **Data Compression:** Compressing thousands of tick-by-tick trades into fixed bars makes historical backtesting and indicator calculation much faster and lighter on storage. [[1](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/), [2](https://www.youtube.com/watch?v=hl2td7wlCWA)]

- **Provider Differences:** Exact values can vary slightly between feeds depending on timezone boundaries (such as UTC vs. exchange hours), trade conditions, corporate action adjustments, and whether block trades or after-hours trades are included. For technical specs on bar intervals, see [Databento](https://databento.com/docs/schemas/ohlcv), or explore minute-level stock datasets on [Hugging Face](https://huggingface.co/datasets/mito0o852/OHLCV-1m). [[1](https://databento.com/docs/schemas/ohlcv), [2](https://huggingface.co/datasets/mito0o852/OHLCV-1m), [3](https://www.ml4trading.io/docs/data/tutorials/01_understanding_ohlcv/)]


### Returns vs. Prices

**Prices** measure the raw dollar value of an asset at a point in time, while **returns** measure the percentage or relative change in that value over a period—making returns the standard input for financial modeling and statistical analysis.

**Why Financial Models Use Returns Instead of Prices**

In financial data analysis and machine learning, raw price series violate the core mathematical assumptions required by most statistical models:

- **Stationarity:** Raw stock prices tend to drift upward or downward over time, meaning their mean and variance change (non-stationary). Regressing one trending price series against another often produces **spurious correlation**. Returns fluctuate around a relatively stable mean (close to zero), making them **stationary** and safe for regression, classification, and time-series models.
- **Comparability & Scale:** A $5 move on a $20 stock is a massive 25% gain, whereas a $5 move on a $500 stock is a minor 1% shift. Returns normalize price movements into a scale-free metric so you can compare assets of completely different prices on equal footing.
- **Return Distributions:** Standard statistical techniques (like linear regression or mean-variance optimization) work much better on distributions that are roughly symmetric and centered. Returns exhibit far cleaner statistical properties than unbounded prices.

---

**Simple Returns vs. Log Returns**

When converting prices $(P_{t})$ into returns $(R_{t})$ or $(r_{t})$, analysts use two primary formulas:

| Feature               | Simple Return $$(R_{t})$$                                                         | Log Return $$(r_{t})$$                                                                |
| --------------------- | --------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| **Formula**           | $\frac{P_t - P_{t-1}}{P_{t-1}} = \frac{P_t}{P_{t-1}} - 1$                         | $\ln\left(\frac{P_t}{P_{t-1}}\right) = \ln(P_t) - \ln(P_{t-1})$                       |
| **Best Use Case**     | Portfolio aggregation across multiple assets                                      | Time-series modeling, multi-period compounding                                        |
| **Cross-Asset Math**  | **Additive:** A weighted sum of asset simple returns equals the portfolio return. | **Not additive:** You cannot take a weighted average of log returns across stocks.    |
| **Multi-Period Math** | **Multiplicative:** (1 + R₁)(1 + R₂) - 1                                          | **Additive:** \($r_1 + r_2 + \dots + r_n$\) equals the total multi-period log return. |
| **Symmetry**          | Asymmetric (+50% followed by -50% leaves you down 25%).                           | Symmetric (+0.405 followed by -0.405 brings you back to 0).                           |
|                       |                                                                                   |                                                                                       |

_(Note: For small daily changes—typically under 2%—simple returns and log returns are nearly identical.)_

---

**Quick Python Example (Pandas)**

If you have a DataFrame `df` with a `'Close'` column from an OHLCV dataset, computing both is standard vectorization:

python

```
import numpy as np
import pandas as pd

# Simple daily return
df['Simple_Return'] = df['Close'].pct_change()

# Log daily return
df['Log_Return'] = np.log(df['Close'] / df['Close'].shift(1))
```

Use code with caution.

_Tip:_ Always check whether your `'Close'` column is **Adjusted Close** (`Adj Close`). Using unadjusted prices across a stock split or dividend payout will create a massive, artificial negative return spike on the ex-date.


### Volatility

**Volatility** measures how widely and rapidly an asset's returns fluctuate around their average over a given period—serving as the standard statistical measure of financial risk and uncertainty.

**How Volatility Is Measured**

Because raw prices drift over time, volatility is calculated from **returns** (typically daily log returns) rather than prices:

- **Standard Deviation (σ):** The root-mean-square dispersion of daily returns around their mean. A higher standard deviation means wider daily price swings.
- **Annualized Volatility:** Financial convention expresses volatility on an annualized basis so different timeframes can be compared directly. Assuming 252 trading days in a year, daily return standard deviation is scaled by the square root of time:  
    $\sigma_{\text{annual}} = \sigma_{\text{daily}} \times \sqrt{252}$

    _(For example, a daily standard deviation of 1% translates to $0.01 \times \sqrt{252} \approx 15.87\%$ annualized volatility.)_

---

**Realized vs. Implied Volatility**

In financial data analysis, "volatility" refers to two distinct concepts depending on whether you are looking backward or forward:

|Metric|Realized (Historical) Volatility|Implied Volatility (IV)|
|---|---|---|
|**Direction**|**Backward-looking** (historical data)|**Forward-looking** (market expectations)|
|**Data Source**|Historical OHLCV / return series|Options contract market prices|
|**How It's Found**|Sample standard deviation of past returns over a rolling window (e.g., 20 or 30 days)|Back-solved from an options pricing model (such as Black-Scholes)|
|**Common Example**|20-day rolling standard deviation of S&P 500 returns|The **Cboe VIX Index** (30-day expected volatility of the S&P 500)|

---

**Key Statistical Properties in Financial Data**

When modeling volatility in Python or machine learning, three empirical behaviors stand out:

- **Volatility Clustering:** Large price swings tend to be followed by more large price swings, and calm periods tend to persist. While returns themselves have near-zero autocorrelation, **squared returns** $(r_{t}^{2})$ or **absolute returns** $(\vert{}r_t\vert{})$ are strongly autocorrelated.
- **Asymmetry (Leverage Effect):** Volatility typically spikes much faster when asset prices drop than when they rise by the same percentage.
- **Fat Tails (Leptokurtosis):** Real-world return distributions have far more extreme outliers (3+ standard deviation events) than a standard normal (Gaussian) distribution predicts.

---

**Quick Python Example (Rolling Volatility)**

Using a Pandas DataFrame `df` with a `'Close'` column, you can compute a 20-day rolling annualized volatility series:

python

```
import numpy as np
import pandas as pd

# 1. Calculate daily log returns
df['Log_Return'] = np.log(df['Close'] / df['Close'].shift(1))

# 2. Compute 20-day rolling annualized volatility
window = 20
df['Volatility_20d'] = df['Log_Return'].rolling(window=window).std() * np.sqrt(252)
```

Use code with caution.


### Fundamental Ratios
**Fundamental ratios** are standardized financial metrics calculated from a company’s financial statements (Balance Sheet, Income Statement, and Cash Flow Statement) to evaluate its intrinsic value, profitability, operational efficiency, and financial health.

While **OHLCV, returns, and volatility** analyze market price behavior (technical and quantitative data), fundamental ratios examine the underlying business performance.

---

**Core Categories of Fundamental Ratios**

1. Valuation Ratios (Is the stock cheap or expensive?)

These compare a company's market price to its underlying financial performance.

- **Price-to-Earnings (P/E):** $\frac{\text{Share\ Price}}{\text{Earnings\ Per\ Share\ (EPS)}}$. Measures how much investors are willing to pay for $1 of current earnings. EPS is Earnings Per Share.
- **Price-to-Book (P/B):** $\frac{\text{Market\ Capitalization}}{\text{Book\ Value\ of\ Equity}}$. Compares market value to accounting net worth (assets minus liabilities).
- **Price-to-Sales (P/S):** $\frac{\text{Market\ Capitalization}}{\text{Total\ Revenue}}$. Useful for valuing early-stage or unprofitable companies that have revenue but no positive earnings yet.
- **Enterprise Value-to-EBITDA (EV/EBITDA):** Compares total business value (including debt, minus cash) to operating cash earnings, allowing cleaner comparisons across companies with different debt loads.

2. Profitability Ratios (How well does the business make money?)

- **Gross / Operating / Net Profit Margin:** $\frac{\text{Profit}}{\text{Revenue}}.$ Shows what percentage of each revenue dollar turns into profit at different stages of operations.
- **Return on Equity (ROE):** $\frac{\text{Net\ Income}}{\text{Shareholders}^{\prime }\text{\ Equity}}$. Measures how efficiently a company generates profits from the capital invested by shareholders.
- **Return on Assets (ROA):** $\frac{\text{Net\ Income}}{\text{Total\ Assets}}$. Shows how effectively management uses total company assets to produce earnings.

3. Liquidity & Solvency Ratios (Can the company pay its bills?)

- **Current Ratio:** $\frac{\text{Current\ Assets}}{\text{Current\ Liabilities}}$. Measures short-term liquidity—whether the company can cover obligations due within the next 12 months (a ratio above 1.0 generally indicates adequate short-term coverage).
- **Debt-to-Equity (D/E):** $\frac{\text{Total\ Debt}}{\text{Shareholders}^{\prime }\text{\ Equity}}$. Measures financial leverage and long-term solvency risk by comparing borrowed funds to shareholder-owned capital.

---

**Key Considerations for Financial Data Analysis**

When incorporating fundamental ratios into Python models or cross-sectional stock analysis, three practical quirks matter:

- **Sector Context:** A "good" ratio depends heavily on the industry. Software companies routinely trade at high P/E and low D/E ratios, whereas utilities and banks naturally carry higher debt and lower P/E multiples. Ratios are best normalized relative to sector peers.
- **Reporting Frequency & Look-Ahead Bias:** Market prices update continuously, while financial statements are released quarterly (10-Q) and annually (10-K) weeks after a quarter ends. In backtesting, you must align ratios to the **filing/announcement date** rather than the fiscal period end date to avoid look-ahead bias.
- **Negative Denominators:** If a company reports negative earnings, its P/E ratio becomes negative or undefined, which can break standard regression or clustering algorithms unless handled via winsorization, ranking, or alternative metrics like Earnings Yield $(\frac{\text{EPS}}{\text{Price}})$. EPS is Earnings Per Share.

---

**Quick Python Example (Cross-Sectional Screening)**

In data analysis, fundamental ratios are typically stored in a table where each row is a ticker and each column is a metric:

python

```
import pandas as pd

# Example fundamental dataset
df = pd.DataFrame({
    'Ticker': ['AAPL', 'MSFT', 'JPM', 'XOM'],
    'Sector': ['Tech', 'Tech', 'Financials', 'Energy'],
    'PE_Ratio': [32.5, 35.1, 11.8, 13.2],
    'ROE': [1.45, 0.38, 0.16, 0.14],
    'Debt_to_Equity': [1.80, 0.35, 1.25, 0.22]
})

# Compute Earnings Yield (inverse of P/E) to handle extreme P/E values cleanly
df['Earnings_Yield'] = 1 / df['PE_Ratio']

# Filter for profitable, lower-valuation companies
value_screen = df[(df['PE_Ratio'] < 15) & (df['ROE'] > 0.12)]
```

Use code with caution.

If you want, we can explore:

- How to **combine fundamental ratios with price/return features** in a regression or classification model
- Reading the three core **financial statements** (Income Statement, Balance Sheet, Cash Flow)
- **Factor investing** (such as Value, Quality, and Momentum factors)
---
---
---
## NOTES (from Google Gemini): Module 1 & 2: Python Basics, Data Visualization, and Stock Analysis

### Time-series manipulation in pandas
- In [Python Pandas](https://pandas.pydata.org/), a **time series** is a `Series` or `DataFrame` indexed by a `DatetimeIndex`, which unlocks specialized, calendar-aware operations for slicing, resampling, shifting, and rolling window calculations. Because the index understands dates and times rather than just row positions, Pandas handles irregular intervals (like weekends and market holidays) automatically.
- See Positron notebook at C:\Users\kelly\OneDrive\Documents\Positron_WORKSPACE\FTA 4005\Study Guide Pandas Time Series.ipynb.
#### .shift()
**`.shift()`** moves data values up or down along a Pandas `Series` or `DataFrame` by a specified number of periods, leaving the index untouched and filling newly vacated positions with `NaN`. In financial time-series analysis, it is the primary tool for aligning past values with the current row (lagging) or aligning future values with the current row (leading).
#### .pct_change()
**`.pct_change()`** calculates the percentage change between the current element and a prior element in a Pandas `Series` or `DataFrame`, acting as a direct shorthand for `(s / s.shift(periods)) - 1`. In financial time-series analysis, it is the fastest vectorized way to compute **simple returns** across single or multiple periods.
#### .rolling()
**`.rolling()`** creates a sliding window object over a Pandas `Series` or `DataFrame` so you can compute moving aggregations—such as moving averages, rolling volatility, and rolling highs/lows—across a fixed number of rows or a fixed time span. Like `.groupby()`, calling `.rolling()` by itself does not compute anything until you chain an aggregation method (such as `.mean()`, `.std()`, `.max()`, or `.apply()`) onto it.
#### candlestick charts
A **candlestick chart** is a financial visualization that displays the **Open, High, Low, and Close (OHLC)** prices for each time interval as a single "candle," showing both the price range and whether buyers or sellers won the period.
#### moving averages
A **moving average** is a rolling calculation that smooths out short-term price noise by averaging an asset's prices over a specified number of recent periods, making the underlying trend direction easier to see. Because the window "moves" forward with each new trading day, the average updates continuously as old prices drop out and new prices enter.

---
---
---
## NOTES (from Google Gemini): Module 3: Simple and Multiple Linear Regression


---
---
---
## NOTES (from Google Gemini): Module 4: Logistic Regression (Classification)


---
---
---
## NOTES (from Google Gemini): Module 5: LASSO and Cross-Validation


---
---
---
## NOTES (from Google Gemini): Module 6: Decision Trees


---
---
---



