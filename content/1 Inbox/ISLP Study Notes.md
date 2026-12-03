ISLP: Introduction to Statistical Learning with Applications in Python (textbook, free PDF)

- 1 Introduction
	- Statistical learning refers to a vast set of tools for understanding data. These
	tools can be classified as supervised or unsupervised.
	- Some types of datasets used in book:
		- Wage
		- Stock Market
		- Gene Expression
	- History of Statistical Learning
		- Early 1800s: least squares, led to linear regression
		- 1936: linear discrimination analysis
		- 1940s: logistic regression
		- Early 1970s: generalized linear model
		- 1980s: non-linear models were computationally feasible; classification and regression trees; generalized additive models; neural network models
		- 1990s: support vector machines
	- ISL(P) is based on the following four premises:
		- Many statistical learning methods are relevant and useful in a wide range of academic and non-academic disciplines, beyond just the statistical sciences.
		- Statistical learning should not be viewed as a series of black boxes.
		- While it is important to know what job is performed by each cog, it is not necessary to have the skills to construct the machine inside the box!
		- We presume that the reader is interested in applying statistical learning methods to real-world problems.
	- Notation and Simple Matrix Algebra
		- (notes not practical...review original text as needed)
	- Datasets:
		- **Auto**, Gas mileage, horsepower, and other information for cars.
		- **Bikeshare**, Hourly usage of a bike sharing program in Washington, DC.
		- **Boston**, Housing values and other information about Boston census tracts.
		- **BrainCancer**, Survival times for patients diagnosed with brain cancer.
		- **Caravan**, Information about individuals offered caravan insurance.
		- **Carseats**, Information about car seat sales in 400 stores.
		- **College**, Demographic characteristics, tuition, and more for USA colleges.
		- **Credit**, Information about credit card debt for 400 customers.
		- **Default**, Customer default records for a credit card company.
		- **Fund**, Returns of 2,000 hedge fund managers over 50 months.
		- **Hitters**, Records and salaries for baseball players.
		- **Khan**, Gene expression measurements for four cancer types.
		- **NCI60**, Gene expression measurements for 64 cancer cell lines.
		- **NYSE**, Returns, volatility, and volume for the New York Stock Exchange.
		- **OJ**, Sales information for Citrus Hill and Minute Maid orange juice.
		- **Portfolio**, Past values of financial assets, for use in portfolio allocation.
		- **Publication**, Time to publication for 244 clinical trials.
		- **Smarket**, Daily percentage returns for S&P 500 over a 5-year period.
		- **USArrests**, Crime statistics per 100,000 residents in 50 states of USA.
		- **Wage**, Income survey data for men in central Atlantic region of USA.
		- **Weekly**, 1,089 weekly stock market returns for 21 years.
	- Book website: http://www.statlearning.com

- 2 Statistical Learning
==🟡BEFORE READING CHAPTER and WHILE COMPILING NOTES FROM READING, pay special attention to these topics and ideas:==
- ==🟡Flexible vs Inflexible statistical learning methods: differences? where best applied?==
- ==🟡Classification vs Regression: differences? how to know which is needed?==
- ==🟡Bias-variance decomposition: how defined? how used?==
- ==🟡Real-life examples when statistical learning and its various methods are useful.==
- ==🟡Parametric vs Non-parametric statistical learning approaches: differences? when to use each? advantages and disadvantages of each?==
- ==🟡K-nearest neighbors method: how defined? how to compute distances? how to make predictions? decision boundaries?==

	- 2.1 What is Statistical Learning?
		- Setup: There is a question about the association between **independent variables**, or **predictors**, or **features**, or **input variables**--designated as $X$ (for multiple variables, $X = X_i$), and a **dependent variable**, or **response**, or **output variable**--designated as $Y$.  This association, or relationship, can be expressed in a very general form as $Y = f(X) + \epsilon$. $f$ represents the *systematic* information that $X$ provides about $Y$, and $\epsilon$ is a *random error term*.

		- Statistical learning refers to a set of approaches for **estimating** $f$.

		- 2.1.1 Why estimate $f$?
			- Two main reasons to estimate *f*: *prediction* and *inference*.
			- **Prediction**
				- Inputs $X$ are plentiful but outputs $Y$ are not easily obtained--therefore predictions of $Y$, $\hat{Y}$, are needed: $\hat{Y} = \hat{f}(X)$
					- $\hat{f}$ represents our estimate for $f$. It is often treated as a *black box*, its exact form is of little concern as long as it yields accurate predictions for $Y$.
					- $\hat{Y}$ represents our prediction for $Y$.
				- The accuracy of $\hat{Y}$ depends on two quantities: *reducible error* and *irreducible error*.
				- The error $\epsilon$ cannot be predicted using $X$.
				- Irreducible error comes from **unmeasured variables** and **unmeasurable variation** that are useful in predicting $Y$.
				- Expected value, E: a probability-weighted average
					- E$(Y-\hat{Y})^2$ = E$[f(X) + \epsilon - \hat{f}(X)]^2$    = $[f(X) - \hat{f}(X)]^2 + Var(\epsilon)$    = Reducible Error + Irreducible Error
				- Main focus of this textbook: **techniques to estimate $f$** with the aim of **minimizing the reducible error**.
			- **Inference**
				- Inference is about the *association* between $Y$ and $X_i$.
					- Which predictors are associated with the response?
					- What is the relationship between the response and each predictor?
					- Can the relationship between $Y$ and each predictor be adequately summarized using a linear equation, or is the relationship more complicated?
	
		- 2.1.2 How do we estimate $f$?
			- **Observations**, or data points, assume *n*, as *training data*.
			- Let $x_{ij}$ represent the value of the $j$th predictor, or input, for observation $i$, where $i$ = 1,2,...,$n$ and $j$ = 1,2,...,$p$.
			- Let $y_i$ represent the response variable for the $i$th observation.
			- (training data formulas...)
			- Find function $\hat{f}$ such that $Y \approx \hat{f}(X)$ for any observation ($X,Y$).
			- Parametric methods
				- Assume a functional form, or shape, of $f$.
				- For example, linear assumption, *linear model*: $f(X) = \beta_0 + \beta_1X_1 + \beta_2X_2 +...+ \beta_pX_p$. Need only to estimate $p+1$ coefficients $\beta_0, \beta_1, \beta_2,..., \beta_p$
				- After selecting a model, need procedure that uses training data to *fit* or *train* the model.
				- Most common approach: *(ordinary) least squares*
				- **Advantage** of the parametric method is that it **reduces the problem of estimating $f$ down to one of estimating a set of parameters**.
				- **Disadvantage** of the parametric method is that the model **usually doesn't match the true $f$**. If the model is too far from the true $f$, then estimates will be poor.
				- **Solution**: choose *flexible* models that can fit many different possible functional forms. But **requires estimating a greater number of parameters**. Can lead to *overfitting* the data--estimate follows the errors, or *noise*, too closely.
			- Non-parametric methods
				- Do not make explicit assumptions about the functional form of $f$, rather seek an estimate of $f$ that gets **as close possible without being too "*rough*" or "*wiggly*."**
				-  **Advantage** of the non-parametric method is that models have potential to fit **a wider range of possible shapes for $f$.**
				- **Disadvantage** of the non-parametric method is that **a very large number of observations is required** to obtain an accurate estimate for $f$.
		- 2.1.3 The trade-off between prediction accuracy and model interpretability
			- Restrictive models are more **interpretable**.
			- MORE INTERPRETABLE and LESS FLEXIBLE >> Subset Selection, Lasso >> Least Squares >> Generalized Additive Models, Trees >> Bagging, Boosting >> Support Vector Machines >> Deep Learning >> LESS INTERPRETABLE and MORE FLEXIBLE
			- Inference works well with simple, relatively inflexible models. (Interpretation is important.)
			- Prediction works more accurately with less flexible models. (Interpretation isn't important.)
		
		- 2.1.4 Supervised versus unsupervised learning
			- Many methods operate in the supervised learning domain. For each observation, $x_i$, there is an associated response measurement, $y_i$.
			- For unsupervised learning, there are no response measurements.
				- One tool that can be used is *cluster analysis*, or clustering: ascertain whether observations fall into **distinct groups**.
				- In practice, group memberships are **unknown**. Sometimes groups are **well separated**, sometimes there is **overlap**. **Automated clustering methods** are important.
				- Sometimes a problem lies between supervised and unsupervised approaches: **semi-supervised learning**, such as when input measurements are relatively easy and cheap to make, but responses are not.
		
		- 2.1.5 Regression versus classification problems
			- Variables: *quantitative* vs *qualitative* (or *categorical*)
				- Quantitative: numerical--generally used for *prediction*
				- Qualitative: *classes* or categories--generally used for *classification*
				- However, that distinction does not always hold!

	- 2.2 Assessing Model Accuracy
		- No one method of statistical approaches is always best, so it's important to know how to decide *which* method is best for a given application. But how?
	
		- 2.2.1 Measuring the quality of fit
			- When using regression (curve-fitting, prediction, etc.), the most commonly used method is *mean squared error* (MSE): $MSE = \frac{1}{n} \sum_{i=1}^{n} (y_i - \hat{f}(x_i))^2$
			- MSE is computed using *training data*, so should really be called *training MSE*.
			- But the goal is to determine MSE for *previously unseen test data*.
			- We want to choose a method so that for a large number of test observations, we get the smallest possible value for: Ave$(y_0-\hat{f}(x_0))^2$, which is the average squared prediction error for test observations ($x_0, y_0$)
			- (examples where attempt is made to find smallest possible value...)
			- When a given method yields a *small training MSE* but a *large test MSE*, we are said to be *overfitting* the data.
		
		- 2.2.2 The bias-variance trade-off
			- U-shape seen in test MSE curves (MSE vs Flexibility?)...result of **two competing properties** of statistical learning methods (spoiler: variance and bias).
			- *Expected test MSE* for a given x_0 can always be decomposed into the sum of three fundamental quantities: *variance* of $\hat{f}(x_0)$, squared *bias* of $\hat{f}(x_0)$, and the variance of the error terms $\epsilon$.
			- **Expected test MSE** refers to the average test MSE obtained with repeated estimated f using large number of training sets, each tested at $x_0$.
			- To minimize expected test MSE, select statistical learning method that simultaneously achieves *low variance* and *low bias*.
				- **Variance** here refers to amount $\hat{f}$ would change if estimated using a different training data set. NOTE: **More flexible** statistical methods have **higher variance**.
				- **Bias** here refers to error introduced by approximating a real-life problem, which might be extremely complicated, by a much simpler model. NOTE: Generally, **more flexible** statistical methods result in **less bias**.
				- Variance goes UP with more flexibility. Bias goes DOWN with more flexibility. The sum of variance and bias goes DOWN then UP, so forms an upward-pointing U-shape.
			- The relationship between bias, variance, and test set MSE is referred to as the ***bias-variance trade-off***. This trade-off is a major theme of this textbook.
				- **Reminder**: MSE is about a model's **goodness of fit**.
				- **Reminder**: MSE can be measured for *training* data (*seen* during training) and for *test* data (*unseen* during training). The bias-variance trade-off applies to **Test MSE**.
				- **Reality check**: In real-life, where f is unobserved, it is generally **not possible to explicitly compute test MSE, bias, or variance** for a given method. Nevertheless, the trade-off should be kept in mind. Cross-validation (covered in Chapter 5 of this textbook) is a way to estimate the test MSE using training data.
		
		- 2.2.3 The classification setting
			- blah

	- 2.3 Lab: Introduction to Python
		- blah

	- PERSONALIZED WRAP-UP TO REINFORCE WHAT WAS COVERED IN THIS CHAPTER
		- ==🟡Flexible vs Inflexible statistical learning methods: differences? where best applied?==
		- ==🟡Classification vs Regression: differences? how to know which is needed?==
		- ==🟡Bias-variance decomposition: how defined? how used?==
		- ==🟡Real-life examples when statistical learning and its various methods are useful.==
		- ==🟡Parametric vs Non-parametric statistical learning approaches: differences? when to use each? advantages and disadvantages of each?==
		- ==🟡K-nearest neighbors method: how defined? how to compute distances? how to make predictions? decision boundaries?==
	
		- *Statistical learning* refers to a set of approaches for determining the relationship between *independent variables* (*predictors* or *features*) and *dependent variables* (*response* or *output*) by **estimating $f$, i**n the form of $Y = f(X) + \epsilon$, where $f$ represents the *systematic* information that $X$ (inputs) provides about $Y$ (output), and $\epsilon$ is a *random error term*.
		- *Parametric* methods involve two steps: 1. **Assume a functional form** (e.g., linear or non-linear, or shape, of *f*. 2. Use training data to ***fit* or *train* the model**--**estimate values of *f*'s parameters**.
		- *Non-parametric* methods **make no explicit assumption about the functional form** of *f*. Rather, they seek an estimate of *f* that gets **as close as possible to the training data points "smoothly", without *overfitting***.
		- *Flexible* models can fit **many different possible functional forms** for *f*. Flexible models involve **many more parameters** that must be estimated.
		- *Bias* results from a *complicated* real-life phenomenon being represented by an *overly simple* model (*f*) that doesn't capture the phenomenon's behavior adequately.
		- *Variance* happens when different training data sets result in different estimates of *f*.
		- *Bias-variance trade-off* is about the compromise made in estimating *f* by accepting different degrees of bias and variance to find the **best fit for test data** (best Test Mean Squared Error, or MSE). From AI: In practice, you use the bias-variance trade-off as a diagnostic rule of thumb: **compare your training error against your validation error to see whether your model is underfitting (high bias) or overfitting (high variance), then adjust model complexity, regularization, or data size until validation error is minimized.**
		- K-Nearest Neighbor ...


- 3 Linear Regression

	- 3.1 Simple Linear Regression
	
	- 3.2 Multiple Linear Regression
	
	- 3.3 Other Considerations in the Regression Model
	
	- 3.4 The Marketing Plan
	
	- 3.5 Comparison of Linear Regression with K-Nearest Neighbors
	
	- 3.6 Lab: Linear Regression
	
	- 3.7 Exercises


- 4 Classification


- 5 Resampling Methods


- 6 Linear Model Selection and Regularization


- 7 Moving Beyond Linearity


- 8 Tree-Based Methods


- 9 Support Vector Machines
	

- 8 Deep Learning


- 9 Survival Analysis and Censored Data


- 10 Unsupervised Learning


- 11 Multiple Testing

