- Module 3 Introduction, Learning Outcomes
	- LO3: Be able to **apply basic data cleaning techniques** to **prepare data for analysis**.
	- LO5: **Apply appropriate descriptive and inferential methods** to **summarize** data and **identify associations and relationships**.
	- LO6: **Use appropriate tools and technology** to **collect**, **process**, **transform**, **summarize**, and **visualize** data.

- **Lesson 3.1 Measures of Center**
	- Introduction, Learning Outcomes
		- 3.1.1 Define and calculate **mean**, **trimmed mean**, **median**, and **mode** for a dataset.
		- 3.1.2 Determine the effect of **outliers** on the mean and the median.
		- 3.1.3 **Use Python** to calculate measures of center for a dataset.
	- **Measures of center** are statistical measurements that provide a **central, or typical, representation of a dataset**. These measures can help indicate **where the bulk of the data is concentrated** and are often called the **data’s central tendency**. The most widely used measures of the center of a dataset are the **mean (average)**, the **median**, and the **mode**.
	- Mean and Trimmed Mean
		- The **mean**, or **average**, (sometimes referred to as the **arithmetic mean**) is the most commonly used measure of the center of a dataset. Sometimes the mean can be **skewed by the presence of outliers**, or data values that are significantly different as compared to the remainder of the dataset. In these instances, the **trimmed mean** is often used to provide a **more representative measure of the center of the dataset**.
		- **Mean**: To calculate the mean, **add the values of all the items** in a dataset and **divide by the number of items**.
			- In data science applications, you will encounter two types of datasets: **sample data** and **population data**. Population data represents **all the outcomes or measurements that are of interest**. Sample data represents outcomes or measurements **collected from a subset**, or part, of the population of interest. Of course in many applications, collecting data from an entire population is **not practical or feasible**, and so we often rely on sample data.
			- ***𝑥-bar*** (x overlined with a bar) is used to indicate the **sample mean**. **∑𝑥** is used to denote the sum of the **sample data values**, and **𝑛** is used to indicate the **number of data values in the sample**, also known as the **sample size**.
			- (see formula...)
			- ***µ*** is used to indicate the **population mean**, where the mean is calculated based on data taken from the **entire population**, and **𝑁** is used to indicate the **number of data values in the population**, also known as the **population size**.
			- (see formula...)
			- The mean can also be determined by its **frequency distribution**. For every unique data value in the dataset, the frequency distribution gives the **number of times, or frequency, that this unique value appears in the dataset**. In this type of situation, the mean can be calculated by **multiplying each distinct value by its frequency**, **summing these values**, and then **dividing this sum by the total number of data values**. When all the values in the dataset are **unique**, this **reduces to the previous formula given for the sample mean**.
			- (see formula...)
		- **Trimmed Mean**: A trimmed mean helps **mitigate the effects of outliers**, which are data values that are **significantly different from most** of the other data values in the dataset.
			- The presence of outlier data values tends to **disproportionally skew the mean** and produce a **potentially misleading result for the mean**.
			- To calculate the trimmed mean for a dataset, first **sort the data in ascending order** (from smallest to largest). Then **decide on a certain percentage of data values to be deleted from the lower and upper ends** of the dataset. This **might represent the extent of outliers** in the dataset; **trimmed mean percentages of 10% and 20% are common**. Then **delete the specified percentage of data values from both the lower end and upper end of the dataset**. Then **find the mean for the remaining undeleted data values**.
		- **Median**: The median provides another measure of central tendency for a dataset. The median is **generally a better measure of the central tendency when there are outliers** (extreme values) in the dataset. Since the median **focuses on the middle value** of the ordered dataset, the median is **preferred when outliers are present** because the median is **not affected by the numerical values of the outliers.**
			- To determine the median of a dataset, first **order the data from smallest to largest**, and then **find the middle value** in the ordered dataset.
			- If there is an **odd number** of data values in the dataset, then **there will be one data value that represents the middle value**, and **this is the median**. If there is an **even number** of data values in the dataset, then to find the median, **add the two middle values together and divide by 2** (this is essentially **finding the mean of the two middle values** in the dataset).
			- Let 𝑛 represent the number of data values in the sample. If 𝑛 is odd, then the median is the data value in position (𝑛+1) / 2. If 𝑛 is even, the median is the mean of the observations in position 𝑛 / 2 and position (𝑛 / 2) + 1.
		- **Mode**: Another measure of center is the mode. The mode is **the data value that occurs with the greatest frequency**. If there are **no repeating data values** in a dataset, then **there is no mode**. If **two data values occur with same greatest frequency**, then there are **two modes**, and we say the data is **bimodal**.
			- The mode can also be applied to **non-numeric (qualitative) data**, whereas t**he mean and the median can only be applied for numeric (quantitative) data**.
	- Influence of Outliers on Measures of Center
		- When **outliers** are present in a dataset, the **mean** may not represent the **center** of the dataset, and the **median** will provide a **better** measure of **center**. The reason is that **the median focuses on the middle value of the ordered dataset**.
	- Using Python for Measures of Center
		- **DataFrame.describe()**: computes a number of statistics.
		- Note that in some cases average and/or median of some columns are **not as meaningful** as the others.

- **Video: Measures of Center, Variation, and Position (13:13**)
	- Mean, median, mode, range
	- Quartile, lower quartile (Q1, median of lower half of data), upper quartile (Q3, median of upper half of data)
	- Five-number summary: lower, median, upper, min, max
	- Interquartile Range (IQR): Q3 - Q1
	- Outlier: beyond lower or upper quartile by more than 1.5 * IQR

- **Video: Measures of Center (mean, median, mode) (13:25)**
	- (more about mean, median, mode...)

- **Practice: Choosing the "best" measure of center**
	- (Khan Academy lessons and quizzes...)

- **Lesson 3.2 Measures of Variation** 
	- Introduction, Learning Outcomes
		- 3.2.1 Define and calculate the **range**, the **variance**, and the **standard deviation** for a dataset.
		- 3.2.2 **Use Python** to calculate measures of variation for a dataset.
	- Providing some measure of the **spread**, or **variation**, in a dataset is crucial to a comprehensive summary of the dataset.
	- The three primary measures of variability are **range**, **variance**, and **standard deviation**.
	- **Range** is a measure of **dispersion** for a dataset that is calculated by **subtracting the minimum from the maximum** of the dataset.
	- **Variance**: The variance provides a **measure of the spread of data values** by using the **squared deviations from the mean**. The more the individual data values differ from the mean, the larger the variance.
		- The **formula** used to calculate variance also depends on whether the data is collected from a **sample** or a **population**. The notation **𝑠2** (s squared) is used to represent the **sample variance**, and the notation **𝜎2** (sigma squared) is used to represent the **population variance**.
			- (see formulas...)
		- An **alternate formula** for the variance is available. It is sometimes used for **more efficient computations**.
			- (see formula...)
		- Notice that the **sample variance** is a **sum of squares**. Its units of measurement are **squares of the units of measurement of the original data**. Since these square units are different than the units in the original data, this can be **confusing**. By contrast, **standard deviation** is measured in the **same units as the original dataset**, and thus the standard deviation is **more commonly used to measure the spread** of a dataset.
	- **Standard Deviation**: The standard deviation of a dataset provides a numerical measure of the **overall amount of variation** in a dataset in the **same units as the data**; it can be used to **determine whether a particular data value is close to or far from the mean**, relative to the **typical distance from the mean**.
		- The standard deviation is **always positive or zero**. It is **small** when the data values are **all concentrated close to the mean**, exhibiting **little variation, or spread**. It is **larger** when the data values are **spread** out more from the mean**, exhibiting **more variation**. A **smaller** standard deviation implies **less variability** in a dataset, and a **larger** standard deviation implies **more variability** in a dataset.
		- There are two different **formulas** for calculating standard deviation. Which formula to use depends on whether the data represents a **sample** or a **population**. The notation **𝑠** is used to represent the **sample standard deviation**, and the notation **𝜎** is used to represent the **population standard deviation**.
			- (see formulas...)
			- Notice that the sample standard deviation is calculated as the **square root of the variance**. This means that once the sample variance has been calculated, the sample standard deviation can then be easily calculated as the **square root of the sample variance**.
	- Coefficient of Variation: The **coefficient of variation (CV)** measures the **variation** of a dataset by calculating the **standard deviation as a percentage of the mean**.
		- (see formulas...)
	- Using Python for Measures of Variation
		- **DataFrame.describe()** computes **standard deviation** as well on **each column of a dataset**. The **std** l(row) lists the standard deviation of each column.

- **Video: Measures of Variation (range and interquartile range) (11:19)**
	- (more on median, Q1, Q3, IQR, and outliers...)

- **Practice: Sample and population standard deviation**
	- (Khan Academy lessons and quizzes...)

- **3.3 Measures of Position**
	- Introduction, Learning Outcomes
		- 3.3.1 Define and calculate **percentiles**, **quartiles**, and **𝑧-scores** for a dataset.
		- 3.3.2 **Use Python** to calculate measures of position for a dataset.
	- Percentiles: **Percentiles** provide a way to assess and compare the **distribution of values** and the **position of a specific data point** in relation to the entire dataset by indicating the **percentage of data points that fall below it**.
		- To calculate percentiles, the data must be ordered from smallest to largest and then the ordered data divided into hundredths.
		- To calculate percentiles for a specific data value in a dataset, first **order the dataset from smallest to largest** and **count the number of data values** in the dataset. **Locate the measurement of interest** and **count how many data values fall below the measurement**.
		- (see formula...)
	- Quartiles: **quartiles** separate data into **quarters**, or four equal parts. To find the quartiles, first find the **median**, or **second quartile**. The **first quartile, 𝑄1** , is the middle value, or median, of the lower half of the data, and the **third quartile, 𝑄3**, is the **middle value of the upper half** of the data.
		- Note the following correspondence between quartiles and percentiles:
			- The **first quartile** corresponds to the **25th percentile**.
			- The **second quartile** (which is the **median**) corresponds to the **50th percentile**.
			- The **third quartile** corresponds to the **75th percentile**.
		- The **interquartile range (IQR)** is a number that indicates the **spread of the middle half**, or the **middle 50%**, of the data. It is the **difference between the third quartile, 𝑄3, and the first quartile, 𝑄1**.
		- To calculate the **lower and upper bounds for outliers**, use the following formulas:
			- LowerBoundforOutliers	=	𝑄1 − (1.5 · IQR)
			- UpperBoundforOutliers	=	𝑄3 + (1.5 · IQR)
	- 𝑧-scores: The **𝑧-score** is a measure of the position of an entry in a dataset that makes use of the mean and standard deviation of the data. It **represents the number of standard deviations by which a data value differs from the mean**.
		- The corresponding 𝑧-score of a measurement considers the given measurement in relation to the mean and standard deviation for the entire population. The **formula** for a 𝑧-score calculation is as follows: **𝑧 = (𝑥 − µ) / 𝜎**.
	- Using Python to Calculate Measures of Position for a Dataset
		- **DataFrame.describe()** computes different measures of position as well on each column of a dataset: min, 25%, 50%, 75%, and max.

* **Video: Histograms** (6:08)
	* (Khan Academy lesson...)

* **Video: Creating a histogram**
	* (Khan Academy lesson...)

* **Practice: Create histograms**
	* (Khan Academy lessons and quizzes...)

* **Video: Interpreting a histogram**
	* (Khan Academy lesson...)

* **Video:  Python Tutorial for Beginners: Understand Python Data Types in 10 minutes (8:41)
	* Variable assignment, int, float, type(), int(), float(), bool, True/False, str, ' ', " ", print(), casting and concatenation, ' " ', " ' ", ' \' ', 

- **Video: Pandas Dataframes #4 - Data Aggregation and Column Manipulation (9:35)**
	- **Create DataFrame from CSV file**: df = pd.read_csv("file_path")
	- **Select entire column**: df\['column_name'\]
	- **Slice rows of a column**: df.loc\[rowStart:rowEnd, 'column_name'\]
	- **Select column conditionally**: df\[ df\[column_name\] > df\[column_name\].mean()  \]
	- **Create new column from operation on two columns**: df\['Difference'\] = df\['Close'\] - df\['Open'\]
	- ***Variation on above***: df\['% Difference'\] = ( ( df\['Close'\] - df\['Open'\] ) / df\['Open'\] ) \* 100
	- **Aggregation**: df\['Difference'\].max()
	- **Filter column**: df\[ df\['High'\]  > df\['High'\].mean() \]
	- **Convert column**, **create new column**: df\['Date'\] = pd.to_datetime(df\['Date'\])   ...   df\['Day of Week'\] = df\['Date'\].dt.dayofweek
	- **Group by**: df.groupby('Day of Week')\['% Difference'\].mean()

- **Video: Pandas DataFrame - Understand the Representation of Data Tables (3:45)**
	- **Index column**, automatically generated (0,1,2,...N), referred to as **indexes**.
	- **Column labels** (can have > 1 level of labels! See https://pandas.pydata.org/docs/user_guide/advanced.html), referred to as **variables**.
	- **Rows**, can be referred to as **observations**, or **records**, or **values**.
	- **Empty observation** or **Missing value**: Pandas automatically assigns value of **NaN** (Not a Number).

- **Video: Histogram in Python - Matplotlib Tutorial - Pandas Tutorial - Define bins, add style, log scale (9:28)**
	- import matplotlib.pyplot as plt
	- **Create DataFrame from Excel file**: df = pd.read_excel('*URL*',  usecols=\['*column_name*'\])
	- **Basic histogram, all columns**: plt.hist()
	- **Basic histogram, specific column**: plt\['*column_name*'\].hist()
	- **Plot a histogram with N bins**: plt.hist( df\['*column_name*'\], bins=*N* )
	- **Plot a histogram with bins defined by a list**: plt.hist( df\['*column_name*'\], bins=\[0, 5, 10, 15, 20, 25, 30, 35, 40, 45\] )
	- **Plot a histogram with bins defined by a range**: plt.hist( df\['*column_name*'\], bins=range(0, 50, 5) )
	- **Exclude some data from histogram**: plt.hist( df\['*column_name*'\], bins=\[20, 25, 30, 35, 40, 45\] )
	- **Log scale for y-axis**: plt.hist( df\['*column_name*'\], bins=range(0, 50, 5), log=True )
	- **Coloring of chart**: plt.hist( df\['*column_name*'\], bins=range(0, 50, 5), color='purple' edgecolor='black' )
	- **Labeling of chart**: plt.xlabel('*x-axis label text*')
	- **Labeling of chart**: plt.ylabel('*y-axis label text*')
	- **Labeling of chart**: plt.title('*chart title text*')
	- **Chart grid on/off**: plt.hist(..., grid=*True/False*)



- HEADING
	- blah
	- SUBHEADING
		- blah
	- SUMMARY: blah

- HEADING
	- blah
	- SUBHEADING
		- blah
	- SUMMARY: blah

- HEADING
	- blah
	- SUBHEADING
		- blah
	- SUMMARY: blah

- Video: blah (0:00)
	- blah

- HEADING
	- blah
	- SUBHEADING
		- blah
	- SUMMARY: blah
