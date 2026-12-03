```mermaid
graph TD

%% ---------- CORE LEVEL ----------
A[Statistics] --> B[Descriptive statistics]
A --> C[Probability and distributions]
A --> D[Inferential statistics]
A --> E[Relationships between variables]

%% ---------- DATA, POPULATION, SAMPLE ----------
B --> B1[Data]
B1 --> B2[Variables]
B2 --> B3[Discrete variable]
B2 --> B4[Continuous variable]
B --> B5[Population]
B --> B6[Sample]
B5 --> B7[Population parameter]
B6 --> B8[Sample statistic]

B7 --> D1[Parameter: mu or p]
B8 --> D2[Statistic: x-bar or p-hat]
D2 --> D1

%% ---------- DESCRIPTIVE: CENTER, SPREAD, PROPORTION ----------
B --> B9[Measures of center]
B9 --> B10[Mean]
B9 --> B11[Median]

B --> B12[Measures of spread]
B12 --> B13[Variance]
B12 --> B14[Standard deviation]
B12 --> B15[Interquartile range]

B --> B16[Sample proportion]

%% ---------- PROBABILITY & DISTRIBUTIONS ----------
C --> C1[Probability]
C --> C2[Random variable]
C2 --> C3[Discrete distributions]
C3 --> C4[Binomial]
C3 --> C5[Poisson]
C2 --> C6[Continuous distributions]
C6 --> C7[Normal distribution]
C6 --> C8[T distribution]

C7 --> C9[Standard normal]
C9 --> C10[Z score]

%% ---------- SAMPLING & SAMPLING DISTRIBUTIONS ----------
C --> C11[Sampling process]
C11 --> C12[Sampling variability]

C --> C13[Sampling distribution]
C13 --> C14[Sampling distribution of mean]
C13 --> C15[Sampling distribution of proportion]

C13 --> C16[Standard error]
C16 --> D3[Margin of error]

C --> C17[Law of large numbers]
C --> C18[Central limit theorem]

C17 --> C13
C18 --> C13

%% ---------- ESTIMATION ----------
D --> D4[Estimation]
D4 --> D5[Estimator]
D4 --> D6[Estimate]
D5 --> D7[Unbiased estimator]

D4 --> D8[Point estimate]
D4 --> D9[Interval estimate]

D8 --> D2
D9 --> D10[Confidence interval]
D3 --> D10
C16 --> D10

%% ---------- HYPOTHESIS TESTING ----------
D --> D11[Hypothesis testing]
D11 --> D12[Null hypothesis H0]
D11 --> D13[Alternative hypothesis Ha]

D11 --> D14[Test statistic]
D14 --> C10
D14 --> C8

D11 --> D15[P value]
D11 --> D16[Significance level alpha]
D16 --> D17[Type I error]
D11 --> D18[Type II error]
D11 --> D19[Power: one minus beta]

D14 --> D15
D15 --> D16
D16 --> D17
D18 --> D19

%% ---------- RELATIONSHIPS: ASSOCIATION, CORRELATION, REGRESSION ----------
E --> E1[Association]
E --> E2[Correlation]
E2 --> E3[Correlation coefficient r]

E --> E4[Simple linear regression]
E4 --> E5[Model: y = b0 + b1 x + error]
E5 --> E6[Slope and intercept parameters]
E5 --> E7[Slope and intercept estimates]

D4 --> E7
D11 --> E8[Inference for slope]
```


