```mermaid
graph TD

%% ---------- CORE LEVEL ----------
A[Statistics] --> B[Descriptive statistics]
A --> C[Probability and distributions]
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

%% ---------- RELATIONSHIPS: ASSOCIATION, CORRELATION ----------
E --> E1[Association]
E --> E2[Correlation]
E2 --> E3[Correlation coefficient r]
```
```mermaid
graph TD

%% ---------- CORE INFERENCE NODES ----------
A[Statistics] --> C[Sampling and inference]
C --> D[Estimation]
C --> H[Hypothesis testing]

%% ---------- SAMPLING & SAMPLING DISTRIBUTIONS ----------
C --> C1[Sampling process]
C1 --> C2[Sampling variability]

C --> C3[Sampling distribution]
C3 --> C4[Sampling distribution of mean]
C3 --> C5[Sampling distribution of proportion]

C3 --> C6[Standard error]
C6 --> C7[Margin of error]

C --> C8[Law of large numbers]
C --> C9[Central limit theorem]

C8 --> C3
C9 --> C3

%% ---------- ESTIMATION ----------
D --> D1[Estimator]
D --> D2[Estimate]
D1 --> D3[Unbiased estimator]

D --> D4[Point estimate]
D --> D5[Interval estimate]

D4 --> D6[Sample statistic, e.g. mean or proportion]
D5 --> D7[Confidence interval]
C7 --> D7
C6 --> D7

%% ---------- HYPOTHESIS TESTING ----------
H --> H1[Null hypothesis H0]
H --> H2[Alternative hypothesis Ha]

H --> H3[Test statistic]
H3 --> H4[Z based tests]
H3 --> H5[T based tests]

H --> H6[P value]
H --> H7[Significance level alpha]
H7 --> H8[Type I error]
H --> H9[Type II error]
H --> H10[Power: one minus beta]

H3 --> H6
H6 --> H7
H7 --> H8
H9 --> H10
```




