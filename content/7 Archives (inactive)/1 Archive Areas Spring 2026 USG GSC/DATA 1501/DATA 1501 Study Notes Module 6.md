- Module 6 Introduction, Learning Outcomes
	- LO5: Apply appropriate descriptive and inferential methods to summarize data and identify associations and relationships
	- LO6: Use appropriate tools and technology to collect, process, transform, summarize, and visualize data.
	- LO7: Be able to draw accurate and useful conclusions from a data analysis
	- LO8: Effectively communicate methods and findings in a variety of modes.
	- AOLO2: Explain the bootstrap methods

- **Module 6 Video, Unit 6: Correlation, Regression, & Causation (3:52)**
	- (notes not taken...)
	1. Visit: https://365datascience.com/tutorials/python-tutorials/linear-regression (NOTE: see actual tutorial notes after these video notes...)
	2. Choose a Python library
	3. Prepare your data & fit the regression line
	4. Assess how well the line fits your data
	5. Make predictions
	- Key Takeaways
		- Correlation
			- How two variables move together
			- Direction: positive or negative
			- Strength: strong vs weak
			- Coefficient r: -1 to +1
		- Linear Regression
			- Goes beyond correlation
			- Fits a line: y = mx + b
			- Predict dependent from independent
			- Best fit via least squares
		- Causation
			- Check assumptions!
			- Fit matters
			- Garbage in, garbage out
			- Beware overinterpretation
			- Correction != causation

- **Video: The (Pearson) Correlation Coefficient Explained (1:28)**
	- Correlation coefficient goes beyond covariance (two variables move in same or opposite directions) to measure how strong is the correlation.
	- Ranges from -1 to +1.
	- +1 => strongest positive correlation
	- -1 => strongest negative correlation
	- 0 => no correlation at all
	- Pearson Correlation Coefficient, **r** (most *popular* correlation coefficient formula): r = covariance / (STD of X) x ( STD of Y)

- **Video: Correlation Does Not Imply Causation: A One Minute Perspective on Correlation vs. Causation (1:41)**
	- Correlation measures the degree of relationship between variables. Degree of interrelation between variables--how they move together. Correlation between X and Y is the same as between Y and X. Graphical: single point.
	- Regression measures how one variable affects the other. Based on causality--cause and effect. One way results, reverse is different. Graphical: best-fitting line that goes through data points and minimizes distance between them.

- **Practice: What is the difference between correlation and causation?
	- (Khan Academy practice problems...)

- **Video: The Differences Between Correlation and Regression (1:41)**
	- (Same video as one above but with slightly different title.)

- **Video: Hypothesis Testing and The Null Hypothesis, Clearly Explained!!! (14:40)**
	- NOTE: this video was recommended in Unit 6 Lab Space before writing a hypothesis for the variables chosen.
	- (this was already viewed in Unit 4...no notes taken)
---
**<<<<<<<< Lesson 6. 1 The Correlation between Variables (Part 1 of 3-lesson set for Module 6) >>>>>>>>**

**==NOTE: I am NOT comprehending most of this chapter...reading about statistics just doesn't TEACH me what I need to understand. Python solutions will help a little if I review them alongside the text. This sucks!==**

- **4.3 Correlation and Linear Regression Analysis**
	- Lesson 4.3 Learning Outcomes
		- 4.3.1 Create scatterplots and calculate and interpret correlation coefficients.
		- 4.3.2 Perform linear regression and determine the best-fit linear equation.
		- 4.3.3 Use Python to calculate correlation coefficients and determine equations of linear regression models.
	- Data scientists are often interested in knowing if there are *relationships*, or a *correlation*, between two numeric quantities.
	- **Correlation analysis** allows for the determination of a *statistical relationship between two numeric quantities, or variables*—an **independent variable** and a **dependent variable**. The independent variable is the variable that you can *change or control*, while the dependent variable is what you *measure or observe* to see how it responds to those changes. **Regression analysis** takes this a step further by *quantifying the relationship between the two variables*, and it can be used to *predict one quantity based on a second quantity*, assuming there is a significant correlation between the two quantities.
	- **Linear regression**—analyzing the relationship between one dependent variable and one independent variable, where the relationship can be *modeled using a linear equation*.
	- Scatterplots and Correlation
		- In **correlation analysis**, we study the relationship between **bivariate data**, which is data collected on *two variables where the data values are paired with one another*. *Correlation measures the association between two numeric variables*.
		- To investigate the correlation between two numeric quantities, the first step is to *collect (𝑥,𝑦) data for the two numeric quantities* of interest and then *create a scatterplot that will graph the (𝑥,𝑦) ordered pairs*. The *independent*, or explanatory, quantity is labeled the *𝑥-variable*, and the *dependent*, or response, quantity is labeled the *𝑦-variable*.
		- A **scatterplot**, or **scatter diagram**, is a graphical display intended to show the *relationship between two variables*. The setup of the scatterplot is that one variable is plotted on the horizontal axis and the other variable is plotted on the vertical axis. *Each pair of data values is considered as an (𝑥,𝑦)* *point*, and the various points are plotted on the diagram. A *visual inspection* of the plot is then made to *detect any patterns or trends* on the scatter diagram.
		- To assess **linear correlation**, examine the graphical trend of the data points on the scatterplot to *determine if a straight-line pattern exists*. If a linear pattern exists, the correlation may indicate either a *positive or a negative correlation*. A *positive* correlation indicates that *as the independent variable increases, the dependent variable tends to increase as well*, or *as the independent variable decreases, the dependent variable tends to decrease (the two quantities move in the same direction)*. A *negative* correlation indicates that *as the independent variable increases, the dependent variable decreases*, or *as the independent variable decreases, the dependent variable increases (the two quantities move in opposite directions)*. If there is *no relationship or association* between the two quantities, where *one quantity changing does not affect the other quantity*, we conclude that there is *no correlation* between the two variables.
		- The **correlation coefficient** is a measure of the *strength and direction* of the correlation between the independent variable 𝑥 and the dependent variable 𝑦. (see formula for ***r*** in textbook...) Note that this value of “𝑟” is sometimes referred to as the “**Pearson correlation coefficient**.”
		- Note that since 𝑟 is calculated using sample data, 𝑟 is considered a *sample statistic* and is used to measure the strength of the correlation for the two *population* variables. Recall that sample data indicates data based on a *subset* of the entire population.
		- Interpret a Correlation Coefficient
			- Once the value of is calculated, this measurement provides two indicators for the correlation:
				1. the *strength of the correlation* based on the *value* of ***r***
				2. the *direction of the correlation* based on the *sign* of ***r***
			- The value of ***r*** gives us this information:
				- The value of ***r*** is always between -1 and +1: -1 <= ***r*** <= 1.
				- The *size* of the correlation indicates the *strength* of the linear relationship between the two variables. Values of close to -1 or to +1 indicate a *stronger* linear relationship.
				- If ***r*** = 0, there is *no* linear relationship between the two variables (*no linear correlation*).
				- If ***r*** = 1, there is *perfect positive correlation*. If ***r*** = -1, there is *perfect negative correlation*. In both of these cases, all the original data points *lie on a straight line*.
				- The *sign* ***r*** of gives us this information:
					- A *positive* value ***r*** of means that when ***x*** increases, ***y*** tends to increase, and when ***x*** decreases, ***y*** tends to decrease (I).
					- A *negative* value ***r*** of means that when ***x*** increases, ***y*** tends to decrease, and when ***x*** decreases, ***y*** tends to increase (I).
		- Test a Correlation Coefficient for Significance
			- If we had data for the entire population...the population correlation coefficient, ...the Greek letter *p* (pronounced “rho”).
				- *p* = population correlation coefficient (unknown)
				- *r* = sample correlation coefficient (known, calculated from sample data)
			- An important step in the correlation analysis is to determine if the correlation is *significant*. ... employ a *hypothesis test*. The hypothesis test lets us decide whether the value of the population correlation coefficient is close to zero or significantly different from zero. We decide this based on the sample correlation coefficient and the sample size n.
			- If the test concludes that the correlation coefficient is significantly different from zero, we say that the correlation coefficient is *significant*. 
				- Conclusion: There is sufficient evidence to conclude that *there is a significant linear relationship* between the two variables because the *correlation coefficient is significantly different from zero*.
				- What the conclusion means: *There is a significant linear relationship between the two variables*. If the test concludes that the correlation coefficient is not significantly different from zero (it is close to zero), we say that *correlation coefficient is not significant*.
			- (...lots of math described mostly in words...)
			- INTERPRETING THE SIGNIFICANCE OF THE SAMPLE CORRELATION COEFFICIENT
				- If is significant and the scatterplot shows a linear trend, the line can be used to predict the value of for values of that are within the domain of observed x-values.
				- If is not significant OR if the scatterplot does not show a linear trend, the line should not be used for prediction.
				- If is significant and the scatterplot shows a linear trend, the line may not be appropriate or reliable for prediction outside the domain of observed x-values in the data.
				- (...Examle 4.22...)
	- Linear Regression
		- A *regression model* is typically developed once the *correlation coefficient has been calculated* and a determination has been made that the *correlation is significant*. The regression model can then be used to predict one quantity (the dependent variable) based on the other (the independent variable).
		- Method of Least Squares and Residuals
			- To create a linear model that best fits the points on a scatterplot, researchers generally use the *least squares method* based on a mathematical algorithm designed to minimize the squared distances from the (x, y) data points to the fitted line.
			- (... *y = mx + b* ...)
			- In linear regression analysis, the equation of the straight line is written in a slightly different way using the model (... *y_hat = a + bx* ...)
			- In this format, *b* is the slope of the line, and *a* is the y-intercept of the line. The notation *y-hat* is called y-hat and is used to indicate a predicted value of the dependent variable *y* for a certain value of the independent variable *x*.
			- (...diagrams, more math words...)
			- (...Example 4.23...)
			- USING TECHNOLOGY FOR LINEAR REGRESSION
				- Typically, technology is used to calculate the best-fit linear model as well as calculate correlation coefficients and scatterplot.
		- Assumptions for Linear Regression
			- (...testing the significance of the correlation coefficient...)
			- These are the assumptions underlying the test of significance:
				1. There is a linear relationship in the population that models the average value of y for varying values of x. In other words, the expected value of y for each particular value lies on a straight line in the population. (We do not know the equation for the line for the population. Our regression line from the sample is our best estimate of this line in the population.)
				2. The y-values for any particular x-value are normally distributed about the line. This implies that there are more y-values scattered closer to the line than are scattered farther away. Assumption (1) implies that these normal distributions are centered on the line: the means of these normal distributions of y-values lie on the line.
				3. The standard deviations of the population y-values about the line are equal for each value of x. In other words, each of these normal distributions of y-values has the same shape and spread about the line.
				4. The residual errors are mutually independent (no pattern).
				5. The data are produced from a well-designed random sample or randomized experiment.
			- (...diagrams...)
	- Using Python for Correlation and Linear Regression
		- Regression equation: y-hat = a + bx
		- Develop a Linear Regression Model
			- Can use Python to:
				- Create a **scatterplot**.
				- Calculate the **correlation coefficient**.
				- Construct the **best-fit linear equation**.
				- **Predict** values of the dependent variable for given values of the independent variable.
			- One option is to use functions from the ***scipy*** library:
				- **Pearsonr( )** for correlation coefficient
				- **linregress( )** for linear regression model
				- **plt.scatter( )** for scatterplot generation
			- (...Example 4.24...)
			- (...see Jupyter notebook solution from textbook code...)
		- Interpret and Apply the Slope and y-Intercept
			- The slope of the line, 𝑏, describes how changes in the variables are related. It is important to interpret the slope of the line in the context of the situation represented by the data. You should be able to write a sentence interpreting the slope in plain English.
			- Interpretation of the Slope
				- The slope of the best-fit line tells us how the dependent variable (𝑦) changes for every one-unit increase in the independent (𝑥) variable, on average.
			- Interpretation of the Intercept
				- The intercept of the best-fit line tells us the expected mean value of 𝑦 in the case where the 𝑥-variable is equal to zero.
				- However, in many scenarios it may not make sense to have the 𝑥-variable equal zero, and in these cases, the intercept does not have any meaning in the context of the problem. In other examples, the x-value of zero is outside the range of the 𝑥-data that was collected. In this case, we should not assign any interpretation to the y-intercept.

---
**<<<<<<<< Lesson 6.2 Linear Regression Basics (Part 2 of 3-lesson set for Module 6) >>>>>>>>**

- **Video: Line Fitting, Residuals, and Correlation (4:05)**
	- Linear regression assumes that the relationship between two variables, x and y, can be modeled by a straight line.
	- y = B0 + (B1)(x) (where B0 means Greek letter Beta sub zero, etc.)
	- For estimates, use y = b0 + (b1)(x)
	- x is called the *explanatory* or *predictor* variable.
	- y is called the *response* variable.
	- (possum data set: total length vs head length)
	- (model to predict head length from total length)
	- y-hat = 41 + 0.59x
	- Data = Fit + Residual
	- Pick linear model where residuals are as small as possible.
	- Correlation describes the strength of a linear relationship between two variables.
	- Correlation, R, varies between -1 and +1.

- **Video: Fitting a Line by Least Squares Regression (6:49)**
	- An objective measure to finding the best line (through a cloud of data points).
	- "Best" means smallest residuals: minimizes the sum of the squared residuals...the "least squares line."
	- Requirements:
		- Data should show a linear trend.
		- Residuals must be nearly normal.
		- Variability of points around the least squares line should be roughly constant.
		- Also, exercise caution when structures are noticed in the data that not accounted for by the least squares line.
	- (Elmhurst college dataset...) (Gift Aid from University vs Family Income)
	- (as Family Income increases, Gift Aid decreases, in a linear trend)
	- (intercept describes average aid if student's family has no (zero, 0) income)
	- Truth is almost always more complex than a simple line.
	- The R-squared value of a linear model describes the amount of variation in the response that is explained by the least squares line.
	- The variance of the response variable...
	- The variability in the residuals describes how much variation remains after using the model.

- **Video: Detailed Overview: Fitting a least squares regression line (44:06)**
	- (long...)
	- There is one point that is ALWAYS exactly on the least squares line: at the intersection **x-mean** and **y-mean**.
	- The intercept of the least squares line often is not of interest, and interpretation isn't relevant.
	- **Treachery of extrapolation**: Remember to take into account the *context* of the data, and ask whether a model is appropriate.
	- **R-squared**: describes the **strength of fit** of a model. How closely does the data cluster fit around the least squares line? R-squared is literally the square of the correlation value, R. What fraction of the variability in the y-value is explained by the model?
		- Formula: R-squared = (difference between variance in the y-values and variance in the residuals), divided by (the variance in the x-values). Remember, variance is s-squared.
	- Can determine relationship between a numerical quantity and a categorical value (e.g., price of item versus "used or new" value).

- **Video: Types of outliers in regression (2:53)**
	- Which outliers are influential? (have strong influence on slope of line)
	- Points that fall horizontally away from the center of the cloud tend to pull harder on the line, so we call them points of **high leverage**. Called an **influential point**.
	- It is tempting to remove outliers, but shouldn't be done without a very good reason.

- **Practice: What is a linear model?
	- (Khan Academy practice problems...)
---
**<<<<<<<< Lesson 6. 3 Linear Regression using  Python (Part 3 of 3-lesson set for Module 6) >>>>>>>>**

- **[365 Data Science tutorial](https://365datascience.com/tutorials/python-tutorials/linear-regression/) How To Perform A Linear Regression In Python (With Examples!)**
	- (claim: 15-minute read--A HUGE LIE...THIS IS AN EXTENSIVE TUTORIAL !!!)
	- (EXTENSIVE, well-written, well-illustrated article!)
	- (could take tons of notes on this article...much is basic and repeats other material in this Module, but also coverage of less-familiar topics...)
	- YouTube video: [The linear regression model](https://www.youtube.com/watch?v=m88h75F3Rl8) (5:07)
		- (simple process flow...)
		- Dependent (predicted), Independent (predictors)
		- Y = F(x1, x2, x3,...,xk)
		- Simple linear regression model: y = B0 + B1x1 + e (B and e are Greek beta and epsilon) (POPULATION formula)
		- y-hat = b0 + b1xw1 (ESTIMATED formula)

- **Web article: NumPy, SciPy, and pandas: Correlation With Python**
	-  ==(CONTENT AND EXAMPLES BELOW ARE WORTH READING AND WORKING THROUGH...LATER, WHEN TIME IS AVAILABLE)==
	- Tutorial objectives:
		- What Pearson, Spearman, and Kendall **correlation coefficients** are
		- How to use SciPy, NumPy, and pandas **correlation functions**
		- How to **visualize** data, regression lines, and correlation matrices with Matplotlib
	- Correlation
		- (basic stuff...)
		- Three correlation coefficients covered in this tutorial:
			- Pearson’s r
			- Spearman’s rho
			- Kendall’s tau
		- **Pearson**’s coefficient measures linear correlation, while the **Spearman** and **Kendall** coefficients compare the ranks of data.
		- ==(EXAMPLES BELOW ARE WORTH WORKING THROUGH...LATER, WHEN TIME IS AVAILABLE)==
		- Example: NumPy Correlation Calculation...
		- Example: SciPy Correlation Calculation...
		- Example: pandas Correlation Calculation...
	- Linear Correlation
		- **Linear correlation** measures the proximity of the mathematical relationship between variables or dataset features to a linear function. If the relationship between the two features is closer to some linear function, then their linear correlation is stronger and the absolute value of the correlation coefficient is higher.
		- Pearson Correlation Coefficient...
		- Linear Regression: SciPy Implementation...
		- Pearson Correlation: NumPy and SciPy Implementation...
		- Pearson Correlation: pandas Implementation...
	- Rank Correlation
		- **Rank correlation** compares the ranks or the orderings of the data related to two variables or dataset features. If the orderings are similar, then the correlation is strong, positive, and high. However, if the orderings are close to reversed, then the correlation is strong, negative, and low. In other words, rank correlation is concerned only with the order of values, not with the particular values from the dataset.
		- Spearman Correlation Coefficient...
		- Kendall Correlation Coefficient...
		- Rank: SciPy Implementation...
		- Rank Correlation: NumPy and SciPy Implementation...
		- Rank Correlation: pandas Implementation...
	- Visualization of Correlation
		- **Data visualization** is very important in statistics and data science. It can help you better understand your data and give you a better insight into the relationships between features. In this section, you’ll learn how to visually represent the relationship between two features with an x-y plot. You’ll also use heatmaps to visualize a correlation matrix.
		- X-Y Plots With a Regression Line...
		- Heatmaps of Correlation Matrices...
	- Conclusion
		- You now know that **correlation coefficients** are statistics that measure the association between variables or features of datasets. They’re very important in data science and machine learning.
		- You can now use Python to calculate:
			- Pearson’s product-moment correlation coefficient
			- Spearman’s rank correlation coefficient
			- Kendall’s rank correlation coefficient
		- Now you can use NumPy, SciPy, and pandas correlation functions and methods to effectively calculate these (and other) statistics, even when you work with large datasets. You also know how to **visualize** data, regression lines, and correlation matrices with Matplotlib plots and heatmaps.

- **Video: Data pre-processing - Simple Linear Regression Part 1 (8:37)**
	- (shows Jupyter notebook being built...very much like our recent Lab Spaces and Assignments...)
	- Somewhat noteworthy, need to try later...
		- dataset.columns
		- dataset.count( )
		- dataset.describe( )
		- dataset.info( )
		- x = dataset.iloc\[: , 0\].values
		- y = dataset.iloc\[: , -1\].values
		- Split the dataset
			- from sklearn.model_selection import train_test_split
			- x_train, x_test, y_train, y_test = train_test_split(x, y, test_size = 0.2, random_state = 0)
		- (...etc...)
		- Train the model
		- (...completed in later videos...)

- **Video: ...Linear Regression Multiple Variables (14:08)**
	- (multivariate regression...)
	- dependent variable = (m1)(independent variable) + ... + (mn)(independent variable) + b
	- Topics
		- Data Preprocessing: Handling NA values
		- Linear Regression Using Multiple Variables
	- (shows Jupyter notebook being built...very much like our recent Lab Spaces and Assignments...)

- **Video: Using SkLearn for Linear Regression (with data splitting) (6:58)**
	- (shows Jupyter notebook being built...very much like our recent Lab Spaces and Assignments...)

---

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