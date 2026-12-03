- Module 5 Introduction, Learning Outcomes
	- LO5: Apply appropriate **descriptive and inferential methods** to summarize data and identify associations and relationships.
	- LO6: Use appropriate tools and technology to **collect, process, transform, summarize, and visualize** data.
	- LO7: Be able to draw accurate and useful **conclusions** from a data analysis.
	- LO8: Effectively **communicate methods and findings** in a variety of modes.
	- AOLO1: Identify goals and methods of **testing hypotheses**.

- **Module 5 Video, Hypothesis Testing and Inference (6:29)**
	- Confidence Interval (CI): tells us how confident we can be that the true value lies within that range.
		- Compute a sample statistic, like a mean or proportion.
		- Choose a confidence interval, commonly 90% or 95%.
		- Build an interval around your sample estimate.
	- What affects the width of the CI?
		- Variability in your data
		- Sample size: bigger sample -> narrower CI
		- Confidence level: higher confidence means wider interval.
	- Bonus method: Bootstrapping--resample your sample with replacement (good to use when distribution is unknown or difficult to model)
	- Hypothesis testing
		- Ask a question
		- State a null hypothesis, H0
		- Collect data
		- Run test, calculate p-value
		- Is p-value < threshold?
			- If YES, reject H0
			- If NO, fail to reject H0
	- Type I Error: "False Alarm", reject null hypothesis when it's actually true
	- Type II Error: "Missed Opportunity", fail to reject a false null hypothesis
	- Writing strong hypothesis statements
		- Independent variable(s)
		- Dependent variable(s)
		- Direction (if relevant)
		- Clarify of statement: avoid ambiguity
	- Statistical Interference
		- Good example
			- States the p-value
			- Compares it to the significance threshold
			- Explains the decision about H0
			- Draws a cautious conclusion
		- Bad example
			- Skips key reasoning steps, overstates conclusion.
			- Doesn't mention H0 or significance level.
			- Makes a causal claim that the evidence doesn't actually prove.

---
**<<<<<<<< Lesson 4.1 Statistical Inference and Confidence Intervals (Part 1 of 2-lesson set for Module 5) >>>>>>>>**

- **4.1 Statistical Inference and Confidence Intervals**
	- Lesson 4.1 Learning Outcomes
		- 4.1.1 Estimate **parameters**, create **confidence intervals**, and calculate s**ample size requirements**.
		- 4.1.2 Apply **bootstrapping** methods for parameter estimation.
		- 4.1.3 Use **Python** to calculate confidence intervals and conduct hypothesis tests.
	- Estimating Parameters with Confidence Intervals
		- **Point estimate**: single value used to estimate a population parameter.
		- **Confidence Interval (CI)**: estimates the range of a population parameter. Provides level of uncertainty of estimate, expressed as a range of values.
		- Confidence interval provides **lower/upper bounds** of population parameter, whereas point estimate is **centered within the interval**.
		- **Mean**: population parameter for mean is ***µ***. Point estimate for *sample mean* is ***x-bar***.
		- **Proportion**: population *proportion* for mean is **p**. Point estimate for *sample proportion* is ***p-hat***.
		- **Unbiased estimator**: statistic that provides an accurate estimate for the corresponding population parameter without over- or underestimating the parameter.
		- To calculate a **confidence interval**, need: **point estimate** and **margin of error**.
		- **Margin of error** (usually denoted by ***E***) provides indication of maximum error of the estimate. Or, maximum distance around point estimate where population parameter exists based on a specific confidence.
		- Lower Bound of CI = Point Estimate - Margin of Error
		- Upper Bound of CI = Point Estimate + Margin of Error
		- Margin of error reflects the desire CI of the researcher.
		- CI is the **probability** that the interval estimate will contain the population parameter, given the estimation process on the parameter is **repeated** over and over. CIs typically range from **80% to 95%**.
		- **Variability** of sample and sample size **both** affect margin of error.
		- Sampling Distribution for the Mean
			- Example: sample size of 1,000, 50 repeated samplings, mean x-bar is calculated for 50 samples x1-bar, x2-bar,...,x50-bar.
			- We can calculate the mean and standard deviation of those x-bars.
				- That mean is equal to the population mean ***µ***. Or,  ***µ-x*** (mu sub x) =  ***µ***
				- That std dev 𝜎–𝑥 (sigma sub x) is equal to the population std dev ***𝜎*** divided by the square root of the sample size ***n***. Or, 𝜎–𝑥 = 𝜎 / root(*n*)
			- **Central limit theorem**: describes relationship between sample distribution of sample means and underlying population. Theorem allows data scientists and researchers to use sample data to generate inferences for population parameters.
			- **Conditions of the central limit theorem**:
				- If random samples are taken from any population with mean ***µ*** and standard deviation ***𝜎***, where the sample size is at least 30, then the distribution of the sample means approximates a normal distribution.
				- If random samples are taken from a population that is normally distributed with mean ***µ*** and standard deviation ***𝜎***, then the distribution of the sample means approximates a normal distribution for any sample size.
		- Confidence Interval for the Mean When the Population Standard Deviation Is Known
			- Here is what is needed to calculate the **confidence interval for the mean when the population standard deviation is known**:
				- A **random sample** is selected from the population.
				- The **sample size is at least 30**, or the underlying population is known to follow a **normal distribution**.
				- The **population standard deviation (𝜎) is known**.
				- E = (z-c) * (𝜎)/root(n)
					- Where z-c (z sub c) is the critical value of the normal distribution and is calculated as the z-core
					- The other term is the **standard error of the mean**.
				- ***(MUST read the textbook to get all the math !!!)***
				- ***(Very helpful example calculations in textbook...!)***
				- ***(see coded solutions in Jupyter notebook for this chapter...!)***
		- Confidence Interval for the Mean When the Population Standard Deviation Is Unknown
			- A confidence interval can still be determined when the population standard deviation is unknown by calculating a sample standard deviation based on the sample data.
			- Here are the conditions required to use this procedure:
				- A **random sample** is selected from the population.
				- The sample size is **at least 30**, or the underlying population is **known to follow a normal distribution**.
				- The ***population standard deviation (𝜎) is unknown***; the **sample standard deviation (𝑠) can be calculated**.
			- **t_c** or **tc** (t sub c)is called the **critical value of the t-distribution**. 
			- The **t-distribution** is a bell-shaped, symmetric distribution **similar to the normal distribution**, though the t-distribution has **“thicker tails”** as compared to the normal distribution.
			- The t-distribution is actually a **family of curves**, determined by a parameter called **degrees of freedom (df)**, where **df is equal to 𝑛 −1**. The critical value 𝑡𝑐 is similar to a z-score and specifies the **area under the t-distribution curve** corresponding to the **confidence level between −𝑡𝑐 and +𝑡𝑐**. Values of 𝑡𝑐 can be obtained using either a **look-up table** or **technology**.
			- ***(MUST read the textbook to get all the math !!!)***
			- ***(Very helpful example calculations in textbook...!)***
			- ***(see coded solutions in Jupyter notebook for this chapter...!)***
		- Confidence Interval for Proportions
			- A **proportion** measures the number of successes in a sample.
			- Terminology:
				- **𝑝** represents the **population proportion**, which is typically **unknown**.
				- **𝑝_hat** represents the **sample proportion**.
				- **𝑥** represents the **number of successes** in the sample.
				- **𝑛** represents the **sample size**.
			- Here are the requirements to use this procedure:
				- A **random sample** is selected from the population.
				- Verify that the normal approximation to the binomial distribution is **appropriate** by ensuring that both **𝑛⁢\*𝑝_hat** and **n\*(1-𝑝_hat)** are **both at least 5**, where 𝑝_hat represents the sample proportion.
			- ***(MUST read the textbook to get all the math !!!)***
			- z_c or 𝑧𝑐 is called the **critical value of the normal distribution** and is calculated as the **z-score**, which includes the area corresponding to the confidence level between −𝑧𝑐 and +𝑧𝑐.
			- ***(Very helpful example calculations in textbook...!)***
			- ***(see coded solutions in Jupyter notebook for this chapter...!)***
	- Sample Size Determination
		- Too small of a sample size may lead to a wide confidence interval that is not very useful. Too large of a sample size can result in wasted resources if a smaller sample size would be sufficient.
		- Sample Size for Confidence Interval for the Mean
			- When determining a confidence interval for a mean, a researcher can use the margin of error formula for the mean; solving this formula algebraically for the sample size (𝑛), the following minimum sample size formula can be used to determine the minimum sample size needed to achieve a certain margin of error:
			- ***(MUST read the textbook to get all the math !!!)***
			- ***(Very helpful example calculations in textbook...!)***
			- ***(see coded solutions in Jupyter notebook for this chapter...!)***
		- Sample Size for Confidence interval for a Proportion
			- (this example refers back to Example 4.5...) 
			- ***(MUST read the textbook to get all the math !!!)***
			- ***(Very helpful example calculations in textbook...!)***
			- ***(see coded solutions in Jupyter notebook for this chapter...!)***
	- Bootstrapping Methods
		- In the earlier discussion of confidence intervals, **certain requirements needed to be met** in order to **use the estimation methods**. For example, **when calculating the confidence interval for a mean**, this requirement was indicated:
			- The sample size is **at least 30**, or the underlying population is **known to follow a normal distribution**.
		- **When calculating the confidence interval for a proportion**, this requirement was noted:
			- Verify that the normal approximation to the binomial distribution is **appropriate** by ensuring that **both 𝑛⁢ * 𝑝_hat and 𝑛 * ⁢(1 −𝑝_hat) are at least 5**.
		- What should a researcher do when these requirements are not met? “**Bootstrapping**” that can be used to **find confidence intervals when the underlying distribution is unknown or if one of the conditions is not met**. This bootstrapping method involves **repeatedly taking samples with replacement**.
		- **Sampling with replacement** means that when a sample is selected, t**he sample is replaced back in the dataset** before selecting the next sample.
		- **Typically**, for bootstrapping, **repeated samples are taken hundreds or thousands of times** and then **the sample mean is calculated for each sample**.
		- The bootstrapping method is considered a **nonparametric method** since the technique **makes no assumptions** about the probability distribution from which the data are sampled. (**Parametric methods**, by contrast, **assume a specific form for the underlying distribution and require estimating parameter**s.)
		- The bootstrapping procedure for confidence interval estimation for a mean or proportion is as follows:
			- Start out with a **random sample of size 𝑛**. **Collect many random bootstrap samples of size 𝑛**—for example, **hundreds or thousands** of such samples. Keep in mind that the sampling is done with **replacement**.
			- **For each sample, calculate the sample statistic,** which is the **sample mean 𝑥_bar** or the **sample proportion 𝑝_hat**.
			- **Rank order the sample statistics from smallest to largest**.
			- For a **95%** confidence interval, find the **percentiles P2.5 and P97.5** in the ranked data. **These values establish the 95% confidence interval**.
			- For a **90%** confidence interval, find the **percentiles P5 and P95**. **These values establish the 90% confidence interval**.
	- Using Python to Calculate Confidence Intervals
		- When calculating confidence intervals, data scientists typically make use of technology to help streamline and automate the analysis. **Python** provides **built-in functions** for confidence interval calculations, such as:
			- norm.interval( )
			- t.interval( )
			- proportion_confint( )
		- ***(Very helpful example calculations in textbook...!)***
		- ***(see coded solutions in Jupyter notebook for this chapter...!)***

- **Video: Foundations for Inference: Point Estimates (18:57)**
	- Topics: point estimates, sampling error and bias, concepts of sampling distribution of a point estimate, Central Limit Theorem (CLT), how these same ideas apply in other applications.
	- Example (almost nothing): President's approval rate...
		- Sampling Error: results from randomness in sampling process
		- Bias: systematic tendency to over- or under-estimate a parameter
	- Example (extensive): Solar Energy (jumps in-and-out of the example...)
		- For the Central Limit Theorem to hold, the sample size is typically considered sufficiently large when n \* p >= 10 and n \* (1 - p) >= 10, which is called the **success-failure condition**.
		- (NOTE: I really struggle with remembering the definition of numerous common statistical terms!)
			- Point estimate
			- Proportion (sample)
			- Standard Error (say, vs Standard Deviation)
			- Z-score
		- Aside: **Plug-in Principle** (plug in a sample value in place of the population value in a formula as an approximation).
		- Same idea extends to other point estimates, such as differences.

- **Video:  Intro to Confidence Intervals via Proportions (9:39)**
	- Capturing a population parameter: point estimate vs confidence interval
	- (equations in video...)
	- (examples in video...)
	- Remember that the confidence interval tries to capture only the population parameter. It does not try to capture individual observations. It says nothing about future samples.

- **Practice: Interpreting confidence levels and confidence intervals
	- (Khan Academy practice problems...)
	- The confidence *level* refers to the long-term success rate of the method, that is, how often this type of interval will capture the parameter of interest.
	- A specific confidence *interval* gives a range of plausible values for the parameter of interest.


- **Video: t-distribution (7:20)**
	- Useful for describing the **distribution of the sample mean** when the **population standard deviation**, sigma, is **unknown**--which is almost always the case.
	- Why a *large* sample? Large samples ensure that:
		- the sampling distribution of the mean is nearly normal
		- the estimate of the standard error is reliable
	- Uncertainty of the standard error estimate is addressed by using the t-distribution.
	- The t-distribution is similar to the normal distribution except that it has "thicker tails." Peak is lower. "Squished in the middle but expanded in the tails." => observations are more likely to fall within two standard deviations from the mean than under the normal distribution, and confidence intervals will be wider.
	- The t-distribution is always centered at zero (note that this isn't the MEAN), and has one parameter--degrees of freedom--that determines the thickness of the tails. The normal distribution has two parameters: the mean and the standard deviation.
	- As df increases, the shape of the t-distribution approaches the normal.
	- Use the t-distribution for inference on a single mean or for comparing two means when the population standard deviations are unknown--which is almost always the case.
	- Calculate the t-stat just as you would the z-stat as the sample mean minus the null value divided by the standard error of the sample mean.
	- Find the p-value as the probability of observed or a more extreme outcome, given that the null hypothesis is true.
	- (examples...)
	- Origins of the t-distribution (A. Student pseudonym, William Gosset) 
	
- **Video: Inference for one mean (9:44)**
	- (example: playing a computer game during lunch affects fullness...)
	- 44 patients, 22 men / 22 women; randomized into 2 groups.
	- Group 1: play solitaire while eating
	- Group 2: eat lunch without distractions
	- Estimating the Mean
		- Point estimate +/- Margin of Error
		- x_bar...formulas...
		- Degrees of freedom for t-statistic: df = n - 1
		- Use t-table to find critical t score
		- Find corresponding tail area for desired confidence level
		- Use R-language, qt( ) function
		- Estimate the average after-lunch snack consumption of people who eat lunch **distracted** using 95% CI.
		- Do these data provide convincing evidence that the amount of snacks consumed by distracted eaters post-lunch is different than the suggested serving size?
		- math...
		- finding the p-value...using R...
		- recap...rejected null hypothesis...distracted eaters ate different amount than suggested serving size...
		- conditions...data is skewed right...would like to see more of the distribution. 
		- (I didn't get much from this video...)
	

- **Video: Paired data (9:03)**
	- 200 observations...high school and beyond survey...reading and writing tests
	- Are reading and writing scores independent? (no)
	- Analyzing paired data
		- When two sets of observations have this special correspondence (not independent), they are said to be **paired**.
		- To analyze paired data, it is often useful to look at the difference in outcomes of each pair of observations. E.g., diff = reading score - writing score
		- Parameter of interest: avg diff of reading and writing scores of **all** HS students, mu_diff
		- Point estimate: avg diff of read and write scores of **sampled** HS students, x_bar_diff
		- distribution of differences, centered around 0 but avg diff is not exactly 0, significant variability
		- Need statistical inference tools...
		- Null hypothesis: mu_diff = 0
		- Alt hypothesis mu_diff != 0
		- t-score...
		- df...
		- distribution...tails...
		- Correct interpretation? a, b, c, d...
		- Summary...
		- (I didn't get much at all from this video...)
	
- **Video: Difference of two means (8:56)**
	- (return to example of computer game during lunch...)
	- estimating the difference between independent means
	- new Standard Error calculation...
	- Standard error of difference between two independent means
	- DF for t-statistic for inference on difference of two means
	- Conditions...
	- (another video I didn't get much out of...)
	
- **Web article: [How to do a t-test in Python](https://thedatascientist.com/how-to-do-a-t-test-in-python/)
	- (no notes taken...)

---
**<<<<<<<<  Lesson 4.2 ... (Part 2 of 2-lesson set for Module 5) >>>>>>>>**

**==NOTE: Notes will be sparse due to lack of time before deadline (a few hours from now)==**

- **4.2 Hypothesis Testing**
	- Lesson 4.2 Learning Outcomes
		- 4.2.1 **Apply hypothesis testing methods** to test statistical claims involving **one sample**.
		- 4.2.2 Use **Python** to assist with hypothesis testing calculations.
		- 4.2.3 Conduct hypothesis tests to **compare two means**, **two proportions**, and **matched pairs data**.

- Testing Claims Based on One Sample
	- The steps for hypothesis testing are as follows:
		- **Set up a null and alternative hypothesis** based on the claim. **Identify whether the null or the alternative hypothesis represents the claim**.
		- **Collect relevant sample data** to investigate the claim.
		- **Determine the correct distribution to be used** to analyze the hypothesis test (e.g., **normal** distribution or **t-distribution**).
		- **Analyze** the sample data to determine if the sample data is **consistent with the null hypothesis**. This will involve statistical calculations involving what is called a **test statistic** and a **p-value** (discussed in the next section).
		- If the sample data is inconsistent with the null hypothesis, then the decision is to **“reject the null hypothesis.”** If the sample data is consistent with the null hypothesis, then the decision is to **“fail to reject the null hypothesis.”**
		- The null hypothesis is labeled as **𝐻0** and is a statement of **equality**. (NOTE: this includes *all three possibilities shown in next bullet!* Apparently, H0 can only NOT be "not equal". The relationship must be consistent with "no effect" or "no change" or "status quo".)
		- The null hypothesis will always contain one of the following three symbols: **=, ≤,or  ≥**.
		- The alternative hypothesis is labeled as **𝐻𝑎** and will be the complement of the null hypothesis.
		- To write the null and alternative hypotheses, **start off by translating the claim into a mathematical statement involving the unknown population parameter**. Depending on the wording, **the claim can be placed in either the null *or* the alternative hypothesis**. Then **write the complement of this statement as the other hypothesis**.
		- There are only t**wo possible decisions** for any hypothesis test, namely:
			- **Reject the null hypothesis**, or
			- **Fail to reject the null hypothesis**.
		- There are **two possible errors** that can be made by the researcher:
			- The researcher **rejects the null hypothesis when in fact the null hypothesis is actually true**, or a **Type I** error.
			- A researcher **fails to reject the null hypothesis when the null hypothesis is actually false**, or a **Type II** error.
		- In hypothesis testing, the **maximum allowed probability of making a Type I error** is called the **level of significance**, denoted by the Greek letter **alpha**, **𝛼**. From a *practical* standpoint, **the level of significance is the probability value used to determine when the sample data indicates significant evidence against the null hypothesis**. This level of significance is typically set to a **small value**, which indicates that the researcher wants the **probability of rejecting a true null hypothesis to be small**. **Typical values of the level of significance** used in hypothesis testing are as follows: **𝛼 =0.01, 𝛼 =0.05, or 𝛼 =0.10**.
		- The **test statistic** is a **numerical value** used to assess the **strength of evidence against a null hypothesis** and is calculated from **sample data** that is used in hypothesis testing. A sample statistic is a numerical value calculated from a **sample of observations drawn from a larger population** such as a **sample mean** or **sample proportion**. The sample statistic is converted to a **standardized test statistic** such as a **z-score** or **t-score** based on the assumption that the null hypothesis is true.
		- When **calculating a p-value as the area under the probability distribution curve**, the corresponding area will be **determined using the location under the curve**, which favors the rejection of the null hypothesis as follows:
			- If the alternative hypothesis contains a **“less than”** symbol, the hypothesis test is called a **“left tailed” test** and the p-value will be calculated as the **area to the left of the test statistic**.
			- If the alternative hypothesis contains a **“greater than”** symbol, the hypothesis test is called a **“right tailed” test** and the p-value will be calculated as the **area to the right of the test statistic**.
			- If the alternative hypothesis contained a **“not equals”** symbol, the hypothesis test is called a **“two tailed” test** and the p-value will be calculated as the **sum of the area to the left of the negative test statistic and the area to the right of the positive test statistic**.
		- **The smaller the p-value, the more the sample data deviates from the null hypothesis, and this is more evidence to indicate that the null hypothesis should be rejected**.
		- The final step in the hypothesis testing procedure is to come to a **final decision regarding the null hypothesis**. This is accomplished by **comparing the p-value with the level of significance** and applying the following rule:
			- **If the p-value ≤ level of significance, then the decision is to “reject the null hypothesis.”**
			- **If the p-value > level of significance, then the decision is to “fail to reject the null hypothesis.”**
	- Testing Claims for the Mean When the Population Standard Deviation Is Known
		- Although the population standard deviation is *typically unknown*, in some cases a *reasonable estimate* for the population standard deviation can be obtained from *past studies or historical data*.
		- Here are the requirements to use this procedure:
			1. A *random sample is selected* from the population.
			2. The *sample size is at least 30*, or the underlying population is *known to follow a normal distribution*.
			3. The *population standard deviation ( ) is known*.
		- When these requirements are *met*, the *normal distribution is used* as the basis for conducting the hypothesis test.
		- For this procedure, the *test statistic will be a z-score* and the *standardized test statistic* is calculated as follows: (see formula in textbook)
		- (see Example 4.13...)
	- Testing Claims for the Mean When the Population Standard Deviation Is Unknown
		- This is a more common application of hypothesis testing for the mean in that *the population standard deviation is typically unknown*; however, the s*ample standard deviation can be calculated based on the sample data*.
		- Here are the requirements to use this procedure:
			1. A *random sample* is selected from the population.
			2. The *sample size is at least 30*, or the underlying population is known to follow a normal distribution.
			3. The *population standard deviation (sigma) is unknown*; the *sample standard deviation (s) is known*.
		- When these requirements are met, the *t-distribution is used* as the basis for conducting the hypothesis test.
		- For this procedure, the *test statistic will be a t-score* and the *standardized test statistic* is calculated as follows: (see formula in textbook)
		- (see Example 4.14...)
	- ==Testing Claims for the Proportion==
		- 
- ==Using Python to Conduct Hypothesis Tests==
	- 
- ==Hypothesis Testing for Two Samples==
	- 
- ==Comparing Two Means==
	- 
- ==Comparing Matched Pairs Data==
	- 
- ==Testing Claims for Two Proportions==
	- 

- **n.n HEADING
	-Blah

- **n.n HEADING
	-Blah

- **Video: Hypothesis Testing Fundamentals (8:12)**
	- Hypothesis testing framework
		- (example from Cherry Blossom Run...)
		- Null hypothesis, H0: no difference in average run time between 2006 and 2012
		- Type I and II errors
		- Significance level, alpha, typically 0.05 or 5%
		- p-value: quantifies the strength of evidence against the null hypothesis; is the probability of observing data at least as favorable to the alternative hypothesis as our current data set, if the null hypothesis is true.
		- (example from college student sleep study...)
		- 
	- Testing hypotheses using confidence intervals
	- Decision errors and significance level
	- Formal testing using p-values
	- Two-sided hypothesis testing with p-values
		- Study showed that average student sleeps about 7 hours per night
		- H0 is mu = 7; Ha = mu > 7: **one-sided** alternative hypothesis
		- In a two-sided hypothesis, add BOTH tails for p-value.
			- New sample data: n = 72, x_bar = 6.83, s = 1.8
			- p_value = 0.4180 > 0.05 => do not reject H0
	

- **Web Article: Writing a Strong Hypothesis Statement**
	- What is a hypothesis statement? A hypothesis statement must be testable. If it cannot be tested, then there is no research to be done.
	- What is a hypothesis? A hypothesis statement posits, or considers, a relationship between two variables.
	- Formulating your hypothesis. One of the best ways to form a hypothesis is to think about “if...then” statements.
	- Refining your hypothesis. Do not be afraid to refine your hypothesis throughout the process of formulation.
	- What makes a hypothesis weak? Can't be tested. Vague. Unclear about posited relationship.
	- The null hypothesis and the alternative hypothesis. The null hypothesis, quite simply, posits that there is no relationship between the variables.
	- Step-by-step sample hypothesis statements. (examples...)
	- Review Checklist
		- Start with a clear thesis question
		- Think about “if-then” statements to identify your variables and the relationship between them
		- Create a null hypothesis
		- Formulate an alternative hypothesis using the variables you have identified
		- Make sure your hypothesis clearly posits a relationship between variables
		- Make sure your hypothesis is testable considering your available time and resources

- **Video: Hypothesis Testing and The Null Hypothesis, Clearly Explained!!! (14:40)**
	- (no notes taken...same as material covered in physical book...)

- **Practice: Writing null and alternative hypotheses
	- (Khan Academy practice problems...)

- **Video: p-values: What they are and how to interpret them (11:21)**
	- (no notes taken...same as material covered in physical book...)

- **Video: Hypothesis Testing and The Null Hypothesis, Clearly Explained!!! (14:40)**
	- (no notes taken...same as material covered in physical book...)

- **Practice: Using P-values to make conclusions
	- (Khan Academy practice problems...)
	- CRAPPY test design, WRONG wording (e.g., ACCEPT the alternative hypothesis!)

- **Video: ... (0:00)**
	- Blah

- **Practice: ...
	- (Khan Academy practice problems...)

- **Video: ... (0:00)**
	- Blah

- **n.n HEADING
	- Blah

- **n.n HEADING
	- Lesson n.n Learning Outcomes

- **n.n HEADING
	- Blah

- **Practice: ...
	- (Khan Academy practice problems...)

- **Practice: ...
	- (Khan Academy practice problems...)

- **Video: ... (0:00)**
	- Blah