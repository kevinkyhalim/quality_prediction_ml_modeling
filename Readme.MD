# Production Quality Prediction for Inertial Measurement Units (IMUs)
This project focused on predicting the production quality of Inertial Measurement Units (IMUs) for a major airline company. By leveraging the Six Sigma DMAIC (Define, Measure, Analyze, Improve, Control) framework, manufacturing data was analyzed to build predictive models, optimize the assembly process, and design a quality diagnostic system. **This github repository will mainly document the techniques documented in the "Analyze" and "Improve" phase of the Six Sigma DMAIC framework.**. In addition, due to NDA with the client, the original data set will not be uploaded, but a description of the dataset will be shown under the exploratory_analysis folder.

## Methodology
This project follows the Six Sigma DMAIC methodology to structure the quality improvement process with a primary focus on applying various data analytics and machine learning techniques to a dataset of 240 IMU units, each described by 18 predictor variables. The Six Sigma DMAIC methodology for this project is briefly described below:
1. **Define**: Set project goals, including creating a predictive model, an optimization method for assembly, and a quality diagnostic model.
2. **Measure**: Pre-processed and understood the dataset provided by the company, which included 18 continuous predictor variables (X1-X18) and 3 categorical quality outcomes (Y1-Y3).
3. **Analyze**: Conducted exploratory data analysis (**code under exploratory_analysis**) and applied several machine learning algorithms(**code under model_analysis**) to build predictive models. This phase is the core of the technical implementation.
4. **Improve**: Developed an optimization model to maximize the yield of high-quality IMUs during the assembly process (**code under optimization_model**).
5. **Control**: Designed a GUI dashboard and proposed a system for continuous monitoring and improvement, including dynamic modeling and reinforcement learning concepts.

## Project Notes
- Project was done fully in R.
- As the project went through iterations of 112 different models (i.e multiple models were evaluated on a data set that has gone through feature selection on top of transformations [log & sqrt]), the codes presented here are snippets of the main feature selection method and machine learning models that was employed throughout the whole project.
- In the end, different models were used to evaluate the 3 categorical outcomes, and the best models we found were the relatively simple multionomial / ordinal logistics regression with datasets that was either log transformed or not transformed.