- DATA 3355 Data Mining
	- Course home page on USG eMajor website: https://emajor.usg.edu/academics/course-descriptions/data-mining.php
	- Reviewed syllabus on eMajor website (GoVIEW no accessible yet)
		- **Course Description**: The course provides an introduction to concepts behind data mining, machine learning, text mining and web mining. Topics include data mining techniques such as classification, regression, association rules, cluster analysis, and recommendation systems used for processes of managing, analyzing, exploring and visualizing Big Data.
		- **Course Learning Objectives**:
			- LO1: Describe basic concepts, methods, and applications of various data mining techniques.
			- LO2: Develop familiarity with popular tools and software used in the industry for data mining.
			- LO3: Apply appropriate data mining techniques and methods for solving practical problems.
		- **Course Units (Modules)**
			- Module 1: Introduction to Data Mining and Python
			- Module 2: Python Basics
			- Module 3: Handling Data using Python
			- Module 4: Data Science Libraries of Python
			- Module 5: Data Analysis and Visualization
			- Module 6: Introduction to Machine Learning
			- Module 7: Machine Learning Methods
			- Module 8: Sentiment Analysis
		- **Required Work**
			- Discussions 15% (1 + 2)
			- Quizzes 30% (1 + 6)
			- Assignments 30% (6)
			- Final Project 25% (1)
		- Required course material
			- No required or recommended textbook. Apparently all content is in GoVIEW, a couple of brief web articles, and a couple of W3Schools tutorials.

- **Web Article: [What is data mining?](https://www.ibm.com/think/topics/data-mining)**
	- What is data mining?
		- AKA Knowledge Discovery in Databases (KDD)
		- Purposes:
			- Describe target data set
			- Predict outcomes by using machine learning algorithms
	- Benefits and Challenges
		- Benefits
			- Discover hidden insights and trends
			- Save budget
			- Solve multiple challenges
		- Challenges
			- Complexity and risk: requires valid data, expert coders, knowledge of Python, R and SQL. Consumer data used in data mining might be personally identifiable information (PII).
			- Cost: setting up pipeline, purchasing data from outside source.
			- Uncertainty: unclear results, inaccurate data, modeling errors or outdated data from a rapidly changing market.
		- Results might appear valid but are in fact random and not to be trusted. Data mining applications find the patterns, but human judgment is still significant.
	- Data mining versus text mining versus process mining
		- Data mining is the overall process of identifying patterns and extracting useful insights from big data sets. This can be used to evaluate both structured and unstructured data to identify new information and is commonly used to analyze consumer behaviors for marketing and sales teams.
		- Text mining—also known as text data mining—is a sub-field of data mining, intended to transform unstructured text into a structured format to identify meaningful patterns and generate novel insights.
		- Process mining sits at the intersection of business process management (BPM) and data mining. Process mining provides a way to apply algorithms to event log data to identify trends, patterns and details of how processes unfold. Process mining applies data science to discover bottlenecks, and then validate and improve workflows.
	- How data mining works
		- The data mining process involves several steps from data collection to visualization to extract valuable information from large data sets. Data mining techniques can be used to generate descriptions and predictions about a target data set. 
		- Data scientists or business intelligence (BI) specialists describe data through their observations of patterns, associations and correlations. They also classify and cluster data through classification and regression methods, and identify outliers for use cases, such as spam detection.
		- Data mining usually includes five main steps:
			1. Set the business objectives
			2. Data selection
			3. Data preparation
			4. Model building and pattern mining
			5. Evaluation of results and implementation of knowledge
	- Data mining techniques
		- Here are some of the most popular types of data mining:
			- Association rules: An association rule is an if/then, rule-based method for finding relationships between variables in a data set. The strengths of relationships are measured by support and confidence. The confidence level is based on how often the if or then statements are true.
			- Classification: Classes of objects are predefined, as needed by the organization, with definitions of the characteristics that the objects have in common. This enables the underlying data to be grouped for easier analysis.
			- Clustering: Closely related to classification, clustering reports similarities, but then also provides more groupings based on differences.
			- Decision tree: This data mining technique uses classification or regression analytics to classify or predict potential outcomes based on a set of decisions. As the decision tree name suggests, it uses a tree-like visualization to represent the potential outcomes of these decisions.
			- K-nearest neighbor (KNN): Also known as the KNN algorithm, K-nearest neighbor is a nonparametric algorithm that classifies data points based on their proximity and association to other available data. This algorithm assumes that similar data points are found near each other. As a result, it seeks to calculate the distance between data points, usually through Euclidean distance, and then it assigns a category based on the most frequent category or average.
			- Neural networks: Primarily used for deep learning algorithms, neural networks process training data by mimicking the interconnectivity of the human brain through layers of nodes. Each node is made up of inputs, weights, a bias (or threshold) and an output. If that output value exceeds the set threshold, it “fires” or activates the node, passing data to the next layer in the network. Neural networks learn this mapping function through supervised learning, making adjustments based on the loss function through the process of gradient descent. When the cost function is at or near zero, an organization can be confident in the model’s accuracy to yield the correct answer.
			- Predictive analytics: By combining data mining with statistical modeling techniques and machine learning, historical data can be analyzed by using predictive analytics to create graphical or mathematical models intended to identify patterns, forecast future events and outcomes, and identify risks and opportunities.
			- Regression analysis: This technique discovers relationships in data by predicting outcomes based on predetermined variables. This can include decision trees and multivariate and linear regression. Results can be prioritized by the closeness of the relationship to help determine what data is most or least significant.
	- Data mining use cases
		- Anomaly detection
		- Assess risk
		- Focus on target markets
		- Improve customer service
		- Increase equipment uptime
		- Operational optimization
	- Industry use cases
		- Customer service
		- Education
		- Finance
		- Healthcare
		- Human resources
		- Manufacturing
		- Retail
		- Sales and marketing
		- Social media
		- Supply chain management (SCM)

* **Web Article**: [How Machine Learning Can Be Helpful in Data Mining - A Complete Guide](https://www.turing.com/kb/how-machine-learning-can-be-helpful-in-data-mining)
	* Data mining is a popular and multidisciplinary field that mainly focuses on finding useful information from a large volume of data. Machine learning (ML), on the other hand, is a subset of data science. ML primarily focuses on creating algorithms that can learn and predict from given data.
	* blah
	![[Pasted image 20261011110946.png]]
	
	* Machine learning
		* A subset of AI
		* ML provides a number of algorithms for building various simple to complex mathematical models and predicts results based on the historical data provided. The choice of algorithm itself is based on the kind of data used and the type of task expected to be done.
	* Data mining
		* Data mining is the process of converting raw data into useful information. Also called Knowledge Discovery in Data (KDD), it is one of the most popular techniques that helps sort valuable information from a large data set. The extracted information can be used to identify patterns, trends, and any useful conclusions.
		* The data mining method can be used in text data, web data, audio, video, image data, and social media data. It simplifies complex works, and can be performed on both relational databases and data warehouses.
		* The KDD process also involves data cleaning, data integration, data selection, data transformation, and delivering the knowledge gained. The output data is stored in a place called a data repository.
		* Data mining is a cost-efficient method compared to other statistical methods. It is widely used in fields like retail, finance, marketing, communication, healthcare, and many other industries with intense consumer demands.
	* Data mining vs machine learning
		* Machine learning and data mining involve a similar goal of analyzing a data set and coming up with a better result, but the process is different for both.
		![[Pasted image 20261011111420.png]]
		* ==🟡(Question: Since the table above suggests Data Mining is always inferior to Machine Learning, when does it ever offer an advantage?)==
	* How machine learning is used in data mining
		* Scenarios where machine learning can help in tackling the challenges of data mining.
			1. The quality of the output of data mining tools depends on the data quality. It ... is important to clean the data before processing it. In such situations, machine learning algorithms are recommended as they can be incorporated with data mining tools to automate the data entry process and get quality data. This combination can easily identify any duplicate data and eliminate it. After this, a random forest algorithm can be used to classify the data.
			2. Data mining tools can be used to identify process-related issues, but they cannot find the root cause of the issues. Machine learning algorithms, on the contrary, can help in solving the problem. We can also introduce software with root cause analysis and data mining tools that can tackle these kinds of issues.		
			3. Real-time data can be structured and unstructured. Some traditional data mining tools can process only structured data and, therefore, are not applicable to unstructured data. This can be solved by using these two machine learning algorithms - Optical Character Recognition (OCR) and Natural Processing Language (NLP). Machine learning techniques help in converting unstructured data to a machine-readable format so that the data mining tool can do a better analysis and make decisions. Note that developers need to pay attention while converting unstructured data into the machine-readable format as they can result in imperfect data and produce errors.		
			4. Sometimes, data mining tools provide less clarity when processing a large number of variables. The addition of data increases the complexity of the data mining outputs which is hard for humans to understand. Data mining tools integrated with machine learning algorithms and computer vision help to overcome this. Hence processed data can be captured and the relevant output can be generated.		
			5. Data mining tools analyze the past performance of the process rather than analyzing the ongoing process. They cannot guarantee predicting performance in the future. Using machine learning applications with data mining can predict the final results and future events. They also send an alert message to users if there are any shortcomings and if any improvements are required.
* ==🟡Perplexity AI answer to my earlier question, when to use each approach:==
	* ==🟡Data Mining: You want to discover useful patterns, relationships, groups, or anomalies in an existing dataset to support human understanding and decisions.==
	* ==🟡Machine Learning: You want to train a model that performs a defined task on previously unseen data, especially when predictions or decisions must be repeated at scale.==
	* ==🟡The common emphasis is on knowledge discovery in data mining versus prediction and automation in machine learning.==
	* ==🟡Data mining is not necessarily manual, and machine learning is not limited to prediction: both can automatically discover patterns. Clustering, for example, fits comfortably in both fields. Likewise, data mining can include predictive modeling. The labels describe overlapping activities rather than competing tools with a universal performance ranking.==
	* ==🟡A useful rule of thumb is: “What useful patterns are in these data?” favors a data-mining perspective; “Can a learned model perform this task reliably on new cases?” favors a machine-learning perspective. A single project can need both.==

**Video: [Intro to Data Mining and Python, Module 1](https://usgecampus.video.yuja.com/V/Video?v=11145506&node=49647635&a=190634531)**
- Data mining is the process of discovering patterns and insights from large data sets.
- Python is our tool of choice. We'll cover the basics.
- Module learning objectives
	- Explain the significance, techniques, and applications of data mining in various industries.
	- Describe how to set up Python programming environment for data analysis.
- Learning materials...
- Setting up Jupyter Notebooks...
- Python...run code in Jupyter notebooks
- (example of using Jupyter...)

**Video: [What is Data Mining and Why is it Important?](https://www.youtube.com/watch?v=mOfPG5ZIY-k)**
- Data mining uses software, algorithms, and statistical methods to identify patterns in data to help answer business questions and predict future trends and behavior.
- Used in areas such as marketing, risk management, fraud detection, cybersecurity, medical diagnosis,  mathematics, cybernetics, and genetics.
- Business advantages of data mining...
- Data mining is a component of the overall data science and analytics process. DM focuses on finding relevant information and data sets, which can then be used for analytics.
- Five major steps in DM:
	- Identification of business issues to analyze data sources such as databases or operational systems
	- Data collection and exploration, including the sampling and profiling of data sets
	- Data preparation and transformation to filter, cleanse, and structure data for analysis
	- Modeling, in which data scientists and other users create, test, and evaluate data mining models
	- Deployment of the models for analytics uses
- (examples of uses in industry...)