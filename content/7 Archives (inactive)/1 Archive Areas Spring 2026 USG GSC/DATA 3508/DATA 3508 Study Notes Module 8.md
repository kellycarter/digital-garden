- **Module 8 Introduction, Learning Objectives**
	- Apply Python to implement fundamental **statistical methods** and **machine learning** algorithms for predictive analytics.
	- Build, test, and evaluate **statistical models** using **data science libraries**, interpreting the results to **inform decision-making** processes.
	- **Present the analysis results** to the audience effectively.

* *(no readings, only videos...module culminates in a Final Project)*

- **Video: MO8 Video1: t-tests and p values (12:49)**
	- Comparisons and relationships: are the differences and relationships "real"?
	- (example of people's height and weight...)
	- **DataFrame**: columns are variables.
	- **Variables** can be Categorical or Numeric.
	- **Categorical** summarization and visualization: count up, represent in table or bar chart.
	- **Numerical** summarization and visualization: compute spread and distribution, represent as range, IQR, STD, median, mean; boxplot, histogram.
	- **Combinations** of variables (categorical, numeric)
	- Specific statistical tests (of significance)
		- one sample proportion test
		- chi-squared
		- t-test
		- ANOVA
		- correlation test
	- Combinations:
		- One categorical: 1 sample proportion test
		- Two categorical: chi-squared
		- One numeric: t-test
		- One numeric and one categorical: t-test or ANOVA (> 2 categories)
		- Two numeric: correlation test
	- Start with a question and hypothesis (null hypothesis and alpha value).
	- Null hypothesis is that there is NO difference (negation of hypothesis).
	- If one numeric variable: compare mean to some other specific value.
	- If two numeric variables: is there a relationship between variables.
	- Correlation: positive, zero, and negative.

- **Video: MO8 Video4: Best Places to Find Datasets for Your Projects (7:44)**
	- Kaggle: hosts own datasets
	- Google Dataset Search: finds datasets on the web at-large
	- FiveThirtyEight: analytical news
	- Data.gov: US govt data
	- GitHub: data from individual developers using GitHub
	- Data.NASA.gov: NASA-specific, highly-specific/detailed

- **Video: MO8 Video3: What is Data Collection? How Data is Collected (2:18)**
	- Data collection: process of gathering data for business decision-making, strategic planning, research, and more.
	- Often collected from multiple sources and a variety of techniques.
	- Collected unknown to user: transaction records, cookies, website visits, social media tracking, keyword tracking.
	- Collected known to user: customer forms, loyalty programs, surveys, service agreements, competitions.
	- Data collection process
		- Identify a business or research issue, and set goals for the project.
		- Gather data requirements to answer the business or research question.
		- Identify the data sets that can provide the necessary information.
		- Set a plan for collecting the data, including collection methods.
		- Collect the available data and begin prepping it for analysis.
	- Laws make data privacy and security bigger considerations when collecting data.
	- Data governance policies should include policies to ensure that data collection practices comply with laws such as GDPR.

- **Video: MO8 Video2: A Beginners Guide To The Data Analysis Process (10:20)**
	- 5 key stages:
		1. Defining the question. (analyst benefits from understanding business environment)
		2. Collecting the data. (first-, second-, third-party data)
			1. First: you/your org collects
			2. Second: first-party data of other orgs
			3. Third: collected, aggregated from numerous sources by a third-party org
			* Data Management Platform (DMP): identify and aggregate data from numerous sources (e.g., Salesforce, SAS, xplenty; OSS: PimCore, D:Swarm)
		3. Cleaning the data (removing errors, duplicates, outliers; removing unwanted data points; structuring data; filling in major gaps)(**70-90% of process time!**)(OSS: OpenRefine, language built-in tools; DataLadder)
		4. Analyzing the data (e.g., univariate/bivariate, time-series, regression analyses)
			1. Descriptive analysis
			2. Diagnostic analysis
			3. Predictive analysis
			4. Prescriptive analysis
		5. Sharing your results (not just showing raw results, but interpreting and presenting in manner suitable for audience; highlight data issues honestly)(reports, dashboards, interactive visualizations)

- **Video: MO8 Video5: Statistics made easy!!! Learn about the t-test, the chi square test, the p value and more (8:58)**
	- Null hypothesis: no difference between groups
	- p-value
	1. Assume null hypothesis is true
	2. Pretend we repeat the experiment many times
	3. What are the odds that random chance would produce the difference?
	4. Calculate the p-value: the probability that the measured difference would occur due to random chance alone if the null hypothesis were true.
	5. p = 0.05 (5%) => Null hypothesis expects to see that difference once every 20 repetitions (same as 5 times every 100 repetitions).
	* The lower the p-value, the more far-fetched the null hypothesis is.
	* Varieties of t-tests:
		* Unpaired: two different groups with same task
			* placebo vs treatment
			* female vs male
			* Americans vs Europeans
		* Paired: same group twice
			* grip strength before vs after eating spinach
			* quiz scores, iPad notes vs paper notes
			* memory, with background music vs no music
	* SUMMARY:
		* A t-test (1) assumes the null hypothesis is true, and then (2) evaluates whether that is a bad assumption.
		* The p-value tells us the probability that the two datasets would have differed due to random chance under the assumption of the null hypothesis.
		* If p < 0.05, you can reject the null hypothesis. This corresponds to a "95% confidence interval".
		* A t-test can be paired (same group tested twice) or unpaired (different groups tested).
