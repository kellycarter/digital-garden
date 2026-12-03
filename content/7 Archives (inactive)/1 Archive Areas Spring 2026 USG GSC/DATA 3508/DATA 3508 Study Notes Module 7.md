- Module 7 Introduction, Summary
	- Exploratory Data Analysis (EDA) with bivariate data
	- ...combinations of data types—be it two categories, a category and a number, or two numbers
	- ...engaging plots and robust statistical tests

- Module 7 Introduction, Learning Objectives
	- Develop skills to handle real-world data by **cleaning**, **transforming**, and **preparing** datasets for analysis, dealing with common issues like **missing values** and data type **conversions**.
	- Apply Python to implement **fundamental statistical methods** and **machine learning algorithms** for **predictive analytics**. **Build**, **test**, and **evaluate** statistical models using data science **libraries**, **interpreting** the results to inform decision-making processes.
	- **Present** the analysis results to the audience effectively.

- **Video: 7 Effective Tips for Presenting Data at Work! (7:31)**
	- Data by itself is useless. Presenters must interpret the data in a meaningful way.
	- Top 7 tips for visualizing data, incorporating charts and graphs into a presentation, and telling a persuasive story:
		1. Never present a single number (it lacks context): compare to historical data, industry benchmarks, or a "best guess". Never compare apples to oranges (it's an invalid comparison).
		2. Highlight 1 (and only 1) focal point for any table, chart, or graph (our brains look for patterns): can present more complex charts in stages (e.g., using transitions); exception is for standalone "decks" (e.g., brochures).
		3. Use colors to provide contrast: smart choice of colors that suggest relative importance, suggest data ownership (e.g., brand color), faint colors/shades for projections.
		4. Be consistent (in style and format throughout the presentation): minimize changes that might disrupt audience focus or pattern recognition.
		5. Comparison chart: include call-outs to provide specific details of its element.
		6. Appropriate chart types: avoid pie charts, line graphs for changes over time, don't manipulate axes unfairly, waterfall to show how one number relates to another (can show progression between two bars of a simple bar chart)
		7. Use stickers (labels?): Examples (W.I.P., For Discussion, Preliminary, illustrative)(odd!)

- **Video: T-test, ANOVA and Chi Squared test made easy (15:06)**
	- What question are you asking? Determines which test you use.
	- T-Test, ANOVA, Chi Squared
	- **T-Test**: difference between means of two groups (sets of samples).
		- NOTES below are from web search...
		- **Key Types of T-Tests**:
			- **One-Sample T-Test**: Compares the mean of a single group against a known mean or a specific value.
			- **Independent Two-Sample T-Test**: Compares the means of two independent (unrelated) groups to determine if they differ.
			- **Paired Sample T-Test**: Compares means from the same group at different times (e.g., pre-test and post-test).
		- **How it Works**
			- **Formulate Hypotheses**: The null hypothesis (H0) assumes no significant difference exists, while the alternative hypothesis (Ha) assumes a significant difference does exist.
			- **Calculate the T-Statistic**: This ratio compares the difference between the means to the variation within the groups.
			- **Compare to Critical Value**: The t-value is compared to a critical value from a t-distribution to determine statistical significance (p-value).
		- **Assumptions**: For a t-test to be valid, the data should follow a normal distribution, the samples should be independent (for independent t-tests), and the variances of the two groups should be approximately equal.
	- **ANOVA** (Analysis of Variance)
		- Have 3 or more populations (t-Test handled 1-2 populations)
		- If a difference in means is proved, how can you determine what's driving that difference?
		- Tukey multiple comparisons of means
		- Example where confidence interval includes 0 (possibility of no difference?)
	- **Chi squared** test
		- Categorical variables and proportions, hypothesis testing
		- (jibberish...)

- **Chapter 19 Exploratory Data Analysis: bivariate (1 of 2)**
	- **Bivariate data**: relationships between *pairs* of variables. Columns are "connected" by indexes; that connection enables meaningful examination of pairs of variable.
	- 19.1	The concept of statistical significance
		- Analysis is about discovering whether or not an *association* exists between variables. Are variables *correlated* in some way?
		- Confirmation bias
			- Natural tendency to interpret information in a way that confirms our prior beliefs.
		- The perils of eyeballing it
			- Is sample "enough" to generalize to the population?
		- A “statistically significant difference”
			- **Statistical test**: uses degree of difference, sample size, and amount of variation to determine significance.
			- ***p*-value**: A *p*-value is a number between 0 and 1. If you run a statistical test on your bivariate data, and the *p*-value is *less than* your *α* (“alpha”) value (normally, .05), then there *is* a statistically significant association between the variables. Otherwise, there isn’t. End of story.
				- For social sciences, use *α* = 0.05
				- For physical sciences, use *α* = 0.01
	- 19.2	Moving on
		- Which statistical test to use?
			- Variable scale of measure *categorical* or *numeric*?
		- Scenarios:
			- 2 x categorical
			- 2 x numeric
			- 1 x categorical and 1 x numeric

- **Chapter 20 Exploratory Data Analysis: bivariate (2 of 2)**
	- 20.1	Three bivariate scenarios
		- Two categorical variables, One categorical variable and one numeric variable, Two numeric variables
	- 20.2	Importing scipy.stats
		- **import scipy.stats**
		- scipy pronounced like "sigh pie"
	- 20.3	**Two categorical** variables
		- (assume use of DataFrame with columns for *gender*, *salary*, *color*, and *followers*)
		- Contingency tables
			- Computes like .value_counts() but for two variables
			- pd.**crosstab**( people.gender, people.color )
		- Plotting two categorical variables
			- (author prefers table over plot for example data...)
		- The χ2 test
			- gender_color = pd.**crosstab**( people.gender, people.color )
			- scipy.stats.**chi2_contingency**(gender_color)
	- 20.4	**One categorical** and **one numeric** variable
		- Grouped box plots
			- people.boxplot('salary',by='gender')
		- The t-test (also, "Student's *t*-test", for historical reasons I seem to remember)
		- More than two groups: ANOVA
	- 20.5	**Two numeric** variables
		- Scatter plots
			- people.plot.**scatter**( x='followers', y='salary' )
	- 20.6	Pearson correlation coefficient (also, Pearson's *r*)
		- scipy.stats.**pearsonr**( people.salary, people.followers )
		- Outputs: **correlation coefficient**, **p-value**
		- **p-value** is compared to threshold ***α*** (say, 0.05 or 0.01) for **statistical significance**
		- **correlation coefficient** is compared to zero (is it negative or positive?)
			- **Positive** numbers indicate **positive correlations**: an **increase** in one of the variables corresponds to an **increase** in the other.
			- **Negative** numbers indicate **negative correlations**: an **increase** in one of the variables corresponds to a **decrease** in the other. 
	- SUMMARY (my own, not from textbook)
		- IF ( **two categorical** variables ) THEN use **Contingency Tables** or **Chi-Squared test**
		* IF ( **one categorical** and **one numeric** variables ) THEN use **Grouped Box Plot** or **t-test** or (if more than two groups) **ANOVA**
		* IF ( **two numeric** variables ) THEN use **Scatter Plots** or **Pearson Correlation Coefficient**
		* For Perplexity AI Pro fact-checking of my logic above, see https://www.perplexity.ai/search/please-give-me-a-tutorial-on-c-CxyozNUTRbuiEG9.QmSxZg#10.


- **HEADING**
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUMMARY: ...

- **Video: title (0:00)**
	- 

- **Video: title (0:00)**
	- 

- **Video: title (0:00)**
	- 




|            | blue | green | **pink** | **purple** | **red** | **yellow** |
| ---------- | ---- | ----- | -------- | ---------- | ------- | ---------- |
| **female** | 240  | 402   | 665      | 644        | 289     | 378        |
| **male**   | 1403 | 0     | 0        | 248        | 463     | 258        |
| other      | 1    | 2     | 2        | 2          | 1       | 2          |


SIMPLE MARKDOWN TABLE EXAMPLE
| Header 1 | Header 2 | Header 3 |
|---|---|---|
| Row 1, Col 1 | Row 1, Col 2 | Row 1, Col 3 |
| Row 2, Col 1 | Row 2, Col 2 | Row 2, Col 3 |

| Header 1     | Header 2     | Header 3     |
| ------------ | ------------ | ------------ |
| Row 1, Col 1 | Row 1, Col 2 | Row 1, Col 3 |
| Row 2, Col 1 | Row 2, Col 2 | Row 2, Col 3 |

- **HEADING**
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUBHEADING
		- 
	- SUMMARY: ...

- **Video: title (0:00)**
	- 
