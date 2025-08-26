
# Classification Algorithms
The following classification models were trained and evaluated for both multi-class and binary prediction scenarios. **Sample codes for each technique is available inside the models folder.**
- **Logistic Regression (and its variants)**
    - Description: This was the foundational model for classification. Due to the nature of the quality levels, two extensions were heavily used:
        - Multinomial Logistic Regression (MLR): Used when the quality levels (e.g., 1, 2, 3, 4) were treated as nominal categories without a natural order.
        - Ordinal Logistic Regression (OLR): Used when the quality levels were treated as ordered categories.
    - Outcome: These models consistently proved to be the most robust and accurate, forming the basis for the final recommended predictive equations.
- **Decision Trees (DT)**
    - Description: A tree-based model that splits the data into regions based on predictor variable values. The model was pruned using cost-complexity pruning to avoid overfitting.
    - Outcome: While easy to interpret, Decision Trees generally had lower predictive accuracy compared to other methods.
- **Random Forest (RF)**
    - Description: An ensemble method that builds multiple decision trees on bootstrapped samples of the data and uses a majority vote for the final classification. It improves upon single decision trees by reducing variance.
    - Outcome: Performed similarly to the pruned Decision Tree model, suggesting that the single tree model was not significantly overfitting the data.
- **Support Vector Machines (SVM)**
    - Description: A powerful classification method that finds an optimal hyperplane to separate data points into different classes. Different kernels (Linear, Radial) were tested to handle non-linear relationships.
    - Outcome: Showed strong performance but was computationally more expensive. Its stability was sensitive to the tuning parameters chosen during cross-validation.
- **K-Nearest Neighbors (KNN)**
    - Description: A non-parametric algorithm that classifies a data point based on the majority class of its 'K' nearest neighbors in the feature space.
    - Outcome: A simple and relatively accurate model, though sensitive to the choice of K and irrelevant features.
- **Neural Networks (Multilayer Perceptron)**
    - Description: A simple neural network with one hidden layer was implemented. The network learns complex patterns by adjusting weights between interconnected nodes.
    - Outcome: Performed well and was comparable to the logistic regression models, but did not offer a significant advantage for this particular dataset given its simplicity.
