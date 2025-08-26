# Required library
library(tree)
main_data = read.csv("main_data.csv")
attach(main_data)

# Data preparation (missing from original)
set.seed(123)  # For reproducibility
train_indices <- sample(nrow(main_data), 0.7 * nrow(main_data))
train <- main_data[train_indices, ]
test <- main_data[-train_indices, ]

# Original cross-validation to find optimal tree size
model2 = tree(Y1.mod ~ PC1 + PC2 + PC3 + PC4, data = main_data)
cv.model2 = cv.tree(model2, FUN = prune.misclass)
names(cv.model2)
cv.model2

# Plotting cross-validation results
par(mfrow = c(1, 2))
plot(cv.model2$size, cv.model2$dev, type = "b", 
     xlab = "Tree Size", ylab = "Cross-Validation Error")
plot(cv.model2$k, cv.model2$dev, type = "b", 
     xlab = "Cost Complexity Parameter", ylab = "Cross-Validation Error")

# Find optimal tree size (missing from original)
optimal_size <- cv.model2$size[which.min(cv.model2$dev)]
cat("Optimal tree size:", optimal_size, "\n")

# Build models on training data (corrected inconsistency)
model_2_2 <- tree(Y1.mod ~ PC1 + PC2 + PC3 + PC4, data = train)  # Fixed: use same predictors and consistent data

# Prune models
prune_model_2_2_1 = prune.misclass(model_2_2, best = 2)
prune_model_2_2_2 = prune.misclass(model_2_2, best = 5)

# Model visualization
par(mfrow = c(1, 3))
plot(model_2_2, main = "Original Tree")
text(model_2_2, pretty = 0)

plot(prune_model_2_2_1, main = "Pruned Tree (size=2)")
text(prune_model_2_2_1, pretty = 0)

plot(prune_model_2_2_2, main = "Pruned Tree (size=5)")
text(prune_model_2_2_2, pretty = 0)

# Model evaluation
# Predictions on test set
pred_original <- predict(model_2_2, test, type = "class")
pred_pruned_2 <- predict(prune_model_2_2_1, test, type = "class")
pred_pruned_5 <- predict(prune_model_2_2_2, test, type = "class")

# Calculate accuracy
accuracy_original <- mean(pred_original == test$Y1.mod)
accuracy_pruned_2 <- mean(pred_pruned_2 == test$Y1.mod)
accuracy_pruned_5 <- mean(pred_pruned_5 == test$Y1.mod)

# Compare model performance
cat("Original Tree Accuracy:", round(accuracy_original, 3), "\n")
cat("Pruned Tree (size=2) Accuracy:", round(accuracy_pruned_2, 3), "\n")
cat("Pruned Tree (size=5) Accuracy:", round(accuracy_pruned_5, 3), "\n")

# Confusion matrices
table(Predicted = pred_original, Actual = test$Y1.mod)
table(Predicted = pred_pruned_2, Actual = test$Y1.mod)
table(Predicted = pred_pruned_5, Actual = test$Y1.mod)