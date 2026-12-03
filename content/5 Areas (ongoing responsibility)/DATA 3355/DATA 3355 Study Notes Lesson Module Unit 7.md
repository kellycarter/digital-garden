- Module 7 topic

- **Video: [Machine Learning Methods]([[[URL](url)]](https://usgecampus.video.yuja.com/V/Video?v=11296520&node=50245919&a=78488375))** (internal to GoVIEW)
	- Confusion Matrices, Hierarchical Clustering, K-Nearest Neighbor methods
	- Module Objectives
		- Understand and apply various clustering techniques to analyze and visualize real-world datasets using hierarchical clustering and K-means.
		- Implement and evaluate the K-Nearest Neighbors algorithm for classification tasks, demonstrating proficiency with Jupyter Notebook and Python libraries.

- Introduction Summary (same as video above)


- **Video: [Machine Learning Fundamentals: The Confusion Matrix]([URL](https://www.youtube.com/watch?v=Kdsp6soqA7o))**
	- Medical measurements
	- Want to predict if a person has heart disease.
	- Many methods to choose from...how do we decide?
	- Start by dividing data into training and testing datasets.
	- Train using each method, then test each method, decide which is best.
	- Use Confusion Matrix: rows correspond to what method predicted; columns correspond to the known truth.
	- Top-left corner: True Positives; Bottom-right corner: True Negatives; Bottom-left corner: False Negatives;  Top-right corner: False Positives
	- Sum one diagonal (top-left to bottom-right): total number of correct predictions. Other diagonal: total number of incorrect predictions. (NOTE: could use diagonals because the particular shape of the matrix allowed it.)
	- (example matrices between Random Forest, K-Nearest Neighbors--Random Forest was better)
	- Apply Logistic Regression to the testing dataset and create a confusion matrix. (example result--very close to Random Forest)
	- Later video: Sensitivity, Specificity, ROC, and AUC.
		- Sensitivity: % true positives identified correctly
		- Specificity: % true negatives identified correctly
		- Receiver Operating Characteristic (ROC): Receiver Operating Characteristic (ROC) curve plots Sensitivity against 1 - Specificity across all possible decision thresholds. A curve closer to the top-left indicates a strong model, while a diagonal line represents random guessing.
		- Area Under the Curve (AUC): quantifies the entire area beneath the ROC curve, scaling from 0.5 (random performance) to 1.0 (perfect separation). It reflects the probability that a positive instance is ranked higher than a negative one.
	- (more complicated example...)

- **Video: [StatQuest: Hierarchical Clustering]([URL](https://go.view.usg.edu/d2l/le/lessons/3597322/topics/79091196))**
	- Often associated with heat maps: columns represent different samples, rows represent measurements from different genes (genetics example).
	- Hierarchical clustering orders the rows and columns based on similarity. Makes it easy to see correlations in the data.
	- Heat maps often come with dendrograms.
	- Measures: Euclidian distance, Manhattan distance
	- Measures: centroid, single-linkage, complete-linkage
	- Clusters are formed based on some notion of "similarity". You have to decide what that is. Most programs have reasonable defaults.

- **Video: [StatQuest: K-means clustering]([URL](https://www.youtube.com/watch?v=4b5d3muPQmA))**
	- (example: clusters of points on a line)
		- Start with K=3
		- Randomly select 3 distinct data points as the initial clusters
		- Measure the distance between the 1st point and the three initial clusters.
		- Assign that 1st point to the nearest cluster.
		- Repeat for the next point. Continue till all points added to a cluster.
		- Calculate the mean of each cluster.
		- Repeat measure-and-cluster till no change from the last iteration.
		- Assess the quality of the clustering by adding up the variation within each cluster.
		- Keep track of these clusters and their total variance, and do the whole thing over again with different starting points.
		- Repeat process a number of times then determine which iteration had best results.
		- How to know best value of K to start with?
		- Method: try different values of K.
		- K=1 is worst case scenario. Compute total variation.
		- Try K=2. Compute total variation...it's better than K=1.
		- Try K=3. It's better than K=2.
		- This continues, but there is a point called an "elbow" where the improvement starts to level off.
		- K-means clustering specifically tries to put the data into the number of clusters you tell it to.
		- Hierarchical clustering just tells you, pairwise, what two things are most similar.
	- (example: clusters in an X-Y plane)
		- Use analogous process to the 1-D example.
	- (example: clusters in a heat map)



- **Video: [title](URL)**

- **Video: [title](URL)**


- **Web Article: [title](URL)**

- **Web Article: [title](URL)**

- **Video: [title](URL)**