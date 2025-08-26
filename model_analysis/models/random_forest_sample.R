library(randomForest)

set.seed(42)

# Data Preparation
main_data = read.csv("main_data.csv")
attach(main_data)

set.seed(123)  # For reproducibility
train_indices <- sample(nrow(main_data), 0.7 * nrow(main_data))
train <- main_data[train_indices, ]
test <- main_data[-train_indices, ]


# Model Training
model1_full.rf <- randomForest(Y1.mod ~ X1 + X2 + X3 + X4 + X5 + X6, 
                               data = train, 
                               mtry = 2, 
                               importance = TRUE)

# model summary.
print(model1_full.rf)


# Prediction & Evaluation
pred.rf_full1 <- predict(model1_full.rf, test, type = "class")
cm.rf1_full <- table(Predicted = pred.rf_full1, Actual = test$Y1.mod)

# confusion matrix.
cat("\nConfusion Matrix:\n")
print(cm.rf1_full)

# Accuracy = (Sum of Diagonal) / (Total Observations)
accuracy <- sum(diag(cm.rf1_full)) / sum(cm.rf1_full)

# Added: Print the accuracy.
cat("\nModel Accuracy:", round(accuracy, 4), "\n")

# Interpretation
varImpPlot(model1_full.rf)