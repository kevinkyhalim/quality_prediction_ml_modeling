# Dataset and Measurement Phase
This section outlines the data used for the Inertial Measurement Unit (IMU) quality prediction project. The information is derived from the Measure Phase of the Six Sigma DMAIC methodology.

## Data Source and Preprocessing
- **Source**: The dataset was provided by the partner airline company and contains data collected during the manufacturing and assembly process of IMUs.
- **Preprocessing**: Initial data cleaning was performed by the company. The provided dataset contained no missing or special values, and all variables were correctly labeled.
- **Outliers**: Outliers were detected during exploratory data analysis. However, as they were considered genuine observations, they were not removed or altered. Their potential impact on the predictive models was noted for consideration in the analysis.

## Dataset Description
The project is based on a static dataset with the following characteristics:
- **Observations**: A total of 240 unique IMU production records.
- **Predictor Variables**: 18 continuous predictor variables (labeled $X_1$ to $X_{18}$). These variables represent key process parameters measured during the manufacturing of the gyroscopes.
    - $X_1$ - $X_6$: Correspond to the x-axis gyroscope.
    - $X_7$ - $X_{12}$: Correspond to the y-axis gyroscope.
    - $X_{13}$ - $X_{18}$: Correspond to the z-axis gyroscope.
- **Output Variables**: 3 categorical output variables (labeled $Y_1$, $Y_2$, and $Y_3$). These represent the final quality characteristic index for the X, Y, and Z gyroscopes, respectively.
- **Quality Levels**: Each output variable has four distinct quality levels:
    - 4: High Quality
    - 3: Normal Quality
    - 2: Low Quality
    - 1: Unacceptable Quality
- **Final Quality Rule**: The final quality of a fully assembled IMU is determined by the lowest quality level among its three gyroscopes ($Y_1$, $Y_2$, $Y_3$).

## Key Assumptions
The analysis was conducted based on the following assumptions:
1. The individual X, Y, and Z axis gyroscope components are manufactured and measured independently before being assembled into a final IMU.
2. The quality characteristic indexes ($Y_1$, $Y_2$, $Y_3$) are predicted prior to assembly.
3. The internal assembly process itself has no impact on the final quality levels of the components.

## Related Code
The following 3 sample codes relevant to the project is provided: 
1. Histogram Code: to build a histogram of the relevant X variables to visualize the distribution of the variables.
2. Correlation Heatmap Code: create a correlation heatmap to view the relationships between different variables.
3. Subset Selection Code: identify the most influential predictor variables for each quality outcome, improving model interpretability and performance by employeing methods such as Best Subset Selection and Lasso (L1 regularization).
4. PCA code: used to transform the original 18 predictor variables into a smaller set of uncorrelated principal components. This helped in visualizing the data and reducing noise.
