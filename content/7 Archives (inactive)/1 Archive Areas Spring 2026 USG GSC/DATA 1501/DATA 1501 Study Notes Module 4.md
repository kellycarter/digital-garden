- Module 4 Introduction, Learning Outcomes
	- LO5: Apply appropriate **descriptive and inferential methods** to **summarize** data and **identify associations and relationships**.
	- LO6: Use appropriate tools and technology to **collect, process, transform, summarize, and visualize data**.
	- LO7: Be able to **draw accurate and useful conclusions** from a data analysis.
	- AOLO2: **Explain the bootstrap methods**.

---
**<<<<<<<< Lesson 4.1 Probability Theory (Part 1 of 2-lesson set for Module 4) >>>>>>>>**

- **3.4 Probability Theory**
	- Lesson 3.4 Learning Outcomes
		- 3.4.1 Describe the **basic concepts of probability** and **apply** these concepts to real-world applications in data science.
		- 3.4.2 Apply **conditional probability** and **Bayes’ Theorem**.
	- **Probability** is a numerical measure that assesses the likelihood of occurrence of an event.
	- Basic Concepts of Probability
		- A data scientist is in interested in expressing probability as a number between 0 and 1 (inclusive), where 0 indicates impossibility (the event will not occur) and 1 indicates certainty (the event will occur). The probability of an event falling between 0 and 1 reflects the degree of uncertainty associated with the event.
			- Terminology:
				- An **outcome** is the result of a single trial in a probability experiment.
				- The **sample space** is the set of all possible outcomes in a probability experiment.
				- An **event** is some subset of the sample space.
			- To calculate probabilities, we can use several approaches, including **relative frequency probability**, which is based on **actual data**, and **theoretical probability**, which is based on **theoretical conditions**.
		- Relative Frequency Probability
			- **Relative frequency probability** is a method of determining the likelihood of an event occurring **based on the observed frequency of its occurrence in a given sample or population**.
			- 𝑃⁡(𝐴) = number of times Event 𝐴 has occurred / number of times the procedure was repeated
		- Theoretical Probability
			- **Theoretical probability** is the method used when the outcomes in a probability experiment are equally likely—that is, under theoretical conditions.
			- Theoretical Probability = number of outcomes for the event of interest / total number of outcomes in the sample space
		- Complement of an Event
			- The **complement of an event** is the set of all outcomes in the sample space that are *not* included in the event.
			- 𝑃⁡(𝐴′) = 1 − 𝑃⁡(𝐴)
	- Conditional Probability and Bayes’ Theorem
		- Conditional Probability
			- A **conditional probability** is the probability of an event *given that another event has already occurred*. The notation for conditional probability is **𝑃⁡(𝐴|𝐵)**, which denotes the **probability of Event 𝐴**, **given that Event 𝐵 has occurred**. The **vertical line** between 𝐴 and 𝐵 denotes the “**given**” condition. (In this notation, the vertical line does not denote division).
			- If the occurrence of one event affects the probability of occurrence for another event, we say that the events are **_dependent_**; otherwise, the events are **_independent_**. **Dependent** events are events where **the occurrence of one event affects the probability of occurrence of another event**. **Independent** events are events where **the probability of occurrence of one event is _not_ affected by the occurrent of another event**.
			- (see formulas and full explanations in textbook...)
			- 𝑃⁡(𝐴|𝐵) = ( 𝑃⁡(𝐴 ⁢and ⁢𝐵) ) / 𝑃⁡(𝐵), where 𝑃⁡(𝐵)≠0
		- Probability of At Least One
			- The phrase “at least one” implies the condition of **one or more successes**. From a sample space perspective, one or more successes is the **complement of “no successes.**”
			- 𝑃⁢(at least one success) = 1 − 𝑃(no successes)
		- Bayes’ Theorem
			- **Bayes’ Theorem** is a statistical technique that allows for the **revision of probability estimates based on new information or evidence** that allows for more accurate and efficient decision-making in uncertain situations.
			- (see formulas and full explanations in textbook...)
			- 𝑃⁡(𝐴|𝐵) = 𝑃⁡(𝐴)·  𝑃⁡(𝐵|𝐴) / 𝑃⁡(𝐵) (or alternate formulas...)
			- (Example 3.21 really helps in understanding...)

- **3.5 Discrete and Continuous Probability Distributions**
	- Lesson 3.5 Learning Outcomes
		- 3.5.1 Describe fundamental aspects of **probability distributions.**
		- 3.5.2 Apply **discrete** probability distributions including **binomial** and **Poisson** distributions.
		- 3.5.3 Apply **continuous** probability distributions including **exponential** and **normal** distributions.
		- 3.5.4 Use **Python** to apply various probability distributions for probability applications.
	- **Probability distributions** are used to **model** various scenarios to help with probability analysis and predictions, and they are used extensively to help formulate probability-based decisions.
	- Overview of Probability Distributions
		- Terminology:
			- **Random variable**—a variable where a single **numerical** value is assigned to a specific outcome from an experiment. Typically the letter *𝑥* is used to denote a random variable. For example, assign the numerical values 1, 2, 3, … 13 to the cards selected from a standard 52-card deck of Ace, 2, 3, … 10, Jack, Queen, King. Notice we cannot use “Jack” as the value of the random variable since by definition a random variable must be a numerical value.
			- **Discrete random variable**—a random variable is considered discrete if there is a **finite or countable number** of values that the random variable can take on. (If there are infinitely many values, the number of values is countable if it possible to count them individually.) Typically, a discrete random variable is the result of a **count** of some kind. For example, if the random variable *𝑥* represents the number of cars in a parking lot, then the values that x can take on can only be whole numbers since it would not make sense to have 𝑥 =15.37 cars in the parking lot.
			- **Continuous random variable**—a random variable is considered continuous if the value of the random variable can take on **any value within an interval**. Typically, a continuous random variable is the result of a **measurement** of some kind. For example, if the random variable *𝑥* represents the weight of a bag of apples, then *𝑥* can take on any value such as *𝑥* =2.45734 pounds of apples.
		- To summarize, the difference between discrete and continuous probability distributions has to do with the nature of the random variables they represent. **Discrete probability distributions** are associated with variables that take on a **finite or countably infinite** number of **distinct** values. **Continuous probability distributions** deal with random variables that can take on **any value within a given range or interval**. It is important to identify and distinguish between discrete and continuous random variables since different statistical methods are used to analyze each type.
	- Discrete Probability Distributions: Binomial and Poisson
		- Binomial Distribution
			- The **binomial distribution** is used in applications where there are **two possible outcomes for each trial** in an experiment and the **two possible outcomes can be considered as success or failure**.
			- Note that the word “success” here does not necessarily imply a **good** outcome. The researcher can define success and failure in **any way**; however, the binomial distribution is applicable when there are only **two outcomes** in each trial of an experiment.
			- The requirements to **identify** a binomial experiment and **apply** the binomial distribution include:
				- The experiment of interest is repeated for a **fixed number of trials**, and **each trial is independent of other trials**.
				- There are **only two possible outcomes for each trial**, which can be labeled as “success” or “failure.”
				- The **probability of success remains the same for each trial** of the experiment.
				- The **random variable 𝑥 will count the number of successes** in the experiment. Notice that since 𝑥 will count the number of successes, this implies that **𝑥 will be a discrete random variable**.
			- When working with a binomial experiment, it is useful to identify two specific parameters in a binomial experiment:
				1. The **number of trials** in the experiment. Label this as **𝑛**.
				2. The **probability of success** for each trial (which is a constant value). Label this as **𝑝**.
			* We then count the **number of successes** of interest as the value of the **discrete random variable**. Label this as **𝑥**.
			* The **probability mass function (PMF)** for the binomial distribution describes the **probability of getting exactly 𝑥 successes in 𝑛 independent Bernoulli trials, each with a probability 𝑝 of success**. The PMF is given by the formula:
			![[PMF formula binomial distribution.png]]
			- Since these computations tend to be complicated and time-consuming, most data scientists will use technology (such as Python, R, Excel, or others) to calculate binomial probabilities.
		- Poisson Distribution
			- The **Poisson distribution** is applied when counting the **number of occurrences in a certain interval**. The **random variable** then counts the **number of occurrences in the interval**.
			- The Poisson distribution is used where the following conditions are met:
				- The experiment is based on **counting the number of occurrences in a specific interval** where **the interval could represent time, area, volume, etc**.
				- The number of occurrences in one specific interval is **independent** of the number of occurrences in a different interval. The PMF is given by the formula:
			![[PMF formula Poisson distribution.png]]
	- Normal Continuous Probability Distributions
		- The **probability density function (PDF)** calculates the corresponding area under the probability density curve to determine the **probability that the random variable will fall within this specific range of values**.
		- Note that the **total area** under the probability density function will **always equal 1**. The probability that a continuous random variable takes on **a specific value 𝑥 is 0**, so we will always calculate the probability for a random variable falling within some **interval of values**.
		- The **normal distribution** is a continuous probability distribution that is symmetrical and bell-shaped. It is used when the frequency of data values **decreases with data values above and below the mean**.
		- The normal distribution has two parameters: the **mean, µ**, and the **standard deviation, 𝜎**. The **mean** represents the **center** of the distribution, and the **standard deviation** measures the **spread**, or **dispersion**, of the distribution. The variable **𝑥** represents the **realization**, or **observed value**, of the random variable **𝑋** that follows a normal distribution.
		- A normal distribution with **mean of 0 and standard deviation of 1** is called the **standard normal distribution** and can be notated as **𝑋~𝑁⁡(0,1)**. Any normal distribution can be standardized by converting its values to **𝑧-scores**.
		- A **𝑧-score** tells you **how many standard deviations from the mean there are for a given measurement**.
		- The **empirical rule** is a method for determining **approximate areas under the normal curve** for measurements that fall within **one, two, and three standard deviations from the mean** for the normal distribution.
		![[Normal distribution with increments of STD.png]]
	- Using Python with Probability Distributions
		- Python provides a number of built-in functions that are part of a library called scipy.stats. Here are a few:
			- binom()—calculate probabilities associated with the binomial distribution
			- poisson()—calculate probabilities associated with the Poisson distribution
			- expon()—calculate probabilities associated with the exponential distribution
			- norm()—calculate probabilities associated with the normal distribution
		- Example: to import: **from scipy.stats import binom**
		- Using Python with the Binomial Distribution
			- The **binom( )** function in Python allows calculations of binomial probabilities. The probability mass function for the binomial distribution within Python is referred to as **binom.pmf( )**.
			- The syntax for using this function is **binom.pmf(x, n, p)**, where: 𝑛 is the number of trials in the experiment, 𝑝 is the probability of success, 𝑥 is the number of successes in the experiment.
		- Using Python with the Normal Distribution
			- The **norm( )** function in Python allows calculations of normal probabilities. The probability density function is sometimes called the cumulative density function, and so this is referred to as **norm.cdf( )** within Python. The norm.cdf( ) function returns the area under the normal probability density function to the left of a specified measurement.
			- The syntax for using this function is **norm.cdf(x, mean, standard_deviation)**, where: x is the measurement of interest, mean is the mean of the normal distribution, standard_deviation is the standard deviation of the normal distribution.

- **Practice: Simple Probability**
	- (Khan Academy practice problems...)

- **Video: Probability: Types of Distributions (7:24)**
	- **Finite** number of outcomes: **discrete** distributions
	- **Infinitely** many number of outcomes: **continuous** distributions
	- Notation scheme: *variable tilde type characteristics*
	- Notation example: X ~ N(*mu, sigma-squared*)
	- Discrete distributions (I revised the wording to work better for me, hoping it's accurate)
		- Single events with all outcomes are equally likely: equiprobable: **Uniform Distribution**
		- Single events with only two possible outcomes (True or False), arbitrary probability: **Bernoulli Distribution**
		- Multiple events with only two possible outcomes over many iterations, arbitrary probability: **Binomial Distribution**
		- Event frequency over a given interval: **Poisson Distribution**
	- Continuous Distributions
		- **Normal Distribution**: mean, spread, outliers; observed frequently in nature
		- **Student's-T Distribution**: small sample approximation of a Normal Distribution, accommodates extreme values significantly better than Normal Distribution
		- **Chi-Squared Distribution**: asymmetric, consists of only non-negative values, typically skewed to the left; not frequently reflected in nature, but useful in hypothesis testing to help determine goodness of fit
		- **Exponential Distribution**: events that are rapidly changing early on
		- **Logistic Distribution**: useful in forecast analysis to determine the cutoff point for a successful outcome

- **Video: Probability Trees (8:23)**
	- **Example**: Swaziland has HIV prevalence of 25.9%. ELISA test for HIV, 99.7% accurate if patient carries HIV, 92.6% if patient does not carry HIV. If patient tests positive, what is probability that patient truly carries HIV.
		- (notes below enhanced with definitions from web search...)
		- **Marginal probability**, probability of an event occurring disregarding any other variables, sum of joint probabilities over all possible outcomes of the other variable(s), P(HIV) = 0.259
		- **Conditional probability**, P(+ | HIV) = 0.997; P(- | HIV) = 0.926
		- **Joint probability** (not clearly covered in video; likelihood of two or more events occurring simultaneously), P( A,B ) = P( HIV and + )
		- **Conditional probability**, likelihood of an even occurring given that another has already occurred, P(HIV | +) = ? (to be determined for this example, below...)
	- Tree diagrams help organize the information to assist in computing answers.
	- Diagram:
		- Beginning node
		- Fork: HIV = **0.259** = P(HIV)
			- + fork= **0.997** = P(+ | HIV) ---> **0.259 x 0.997 = 0.2582**
			- - fork = 1 - 0.997 = **0.003** = P(- | HIV) ---> **0.259 x 0.003 = 0.0008**
		- Fork: no HIV = 1 - 0.259 = **0.741** = P(no HIV)
			- + fork = 1 - 0.926 = **0.074** = P(+ | no HIV) --->  **0.741 x 0.074 = 0.0548**
			- - fork = **0.926** = P(- | no HIV) ---> **0.741 x 0.926 = 0.6862**
		- P(HIV | +) = ( probability of + and carrying HIV ) / ( probability of testing + ) = ( 0.2582 ) / ( 0.2582 + 0.0548 ) = 0.82 or 82%
	- Bayes Theorem, general form:
		- P( A | B ) = P( A and B ) / P(B), NOTE: denominator can be expanded
	- Bayes Theorem, this example:
		- A = HIV
		- B = +
		- P( HIV | + ) = P( HIV and + )  /  ( P( HIV and + ) + P( no HIV and + ) )
	- (nice video...clearly narrated...pretty good visuals...maybe worth exploring channel...)

- **Video: Probability distribution for random variable (6:47)**
	- (Khan Academy lecture/demonstration...boring, too simple for this point in course)

- **Video: Probability with discrete random variable example (3:50)
	- (Khan Academy lecture/demonstration...)

- **Practice: Probability with discrete random variable example
	- (Khan Academy practice problems...)

---
**<<<<<<<<  Lesson 4.2 Randomization (Part 2 of 2-lesson set for Module 4) >>>>>>>>**

- **Video: Techniques for generating a simple random sample (6:25)**
	- (Khan Academy lecture/demonstration...)

- **Practice: Techniques for generating a simple random sample
	- (Khan Academy practice problems...)

- **Video: The Monty Hall problem (7:23)**
	- (Khan Academy lecture/demonstration...well done video!)

- **Video: Bootstrapping Main Ideas!!! (9:27)**
	- StatQuest...BAM!
	- Example: new drug to treat an illness, give to 8 patients, 5 got better, 3 got worse
	- Mean = 0.5...not a huge improvement, but maybe better than no drug at all?
	- Maybe the 5 patients who felt better already were healthy.
	- Maybe the 3 who got worse were already unhealthy.
	- So, maybe the mean results from random things we can't control.
	- What can we do?
		- Replicate the experiment numerous times, can develop a histogram that gives better insight into the mean.
		- Bootstrapping:
			- Create a number line
			- Choose one sample at random, and place on number line.
			- Repeat that for a total of 8 times. Note: possible to draw same sample more than once.
			- Terminology alert! **Sampling with Replacement**
			- Always draw N samples if the original number of items to sample from was N.
			- New dataset is called a **Bootstrapped Dataset**.
			- Compute a new mean...it can be different than before.
			- Add that mean as a block to a histogram
			- Start over with a fresh number line.
			- Repeat the Sampling with Replacement, resulting in yet another new mean.
			- Add that mean as a block to a histogram
			- This process is called **Bootstrapping**.
				- Make a **Bootstrapped Dataset**.
				- Calculate *something* (e.g., the mean, median, standard deviation).
				- Keep track of that *calculation*.
				- Repeat steps 1-3 numerous times (even 1000s of times using a computer).
			- BAM !!!
			- By looking at the resulting histogram, we can get a sense of what might happen if we repeated the experiment.
			- Can calculate the Standard Error of the histogram. A **95% Confidence Interval** is just an interval that covers 95% of the **Bootstrapped** calculations.
			- DOUBLE BAM !!!
			- 95% Confidence Interval covers the value of 0, so we cannot reject the null hypothesis (that the drug isn't doing anything).
			- This is a type of Hypothesis Testing.
			- There are other ways to use Bootstrapping to calculate Confidence Intervals.
			- Can instead use a formula.
			- Bootstrapping can be applied to *any statistic* to create a histogram of what might happen if we repeated the experiment numerous times.
			- And we can use that histogram for calculations like Standard Errors and Confidence Intervals with no concern for there being a formula or not.
			- Could have calculated median instead of mean.
			- TRIPLE BAM !!!

- **Video: Python Random Module Functions - Coding Examples (random, randint, choice, randrange) (5:46)**
	- (example of Python coding session...)
	- **random( )**: generates random number between 0 and 1 (inclusive)
		- import random as rd
		- print( rd.random() )
	- **randint( )**: generates random number between a given range (inclusive)
		- import random as rd
		- print( rd.randint(5, 10) )
	- **choice( )**: random choice from a given sequence
		- import random as rd
		- mylist = \[ "John", "Amit", "Mark", "Warner", "Smith" \]
		- print( mylist )
		- print( rd.choice(mylist) )
	- **randrange( )**: generates random number between a given range with optional step size (inclusive)
		- import random as rd
		- print( rd.randrange(5, 10) )
		- print( rd.randrange(5, 10, 2) )

- **Video: Python Random Number Generator (6:51)**
	- (note: content that is repetitive after previous video will be mostly ignored...)
	- Random module
	- Pseudo-random generators should not be used for ***security***, but useful for other purposes.
	- r**andom( )**
	- NOTE, with question: notation \[ 3, 7 ) apparently means "inclusive" and "exclusive", but used in math, not Python?
	- **normalvariate( mu, sigma )**: generate numbers of normal distribution with mean mu and standard deviation sigma.
	- **randint( )**: generate random INTEGER
	- **choice( )**: generate random choice from list that is NOT a number