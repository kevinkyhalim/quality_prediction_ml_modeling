library(stats)  # For PCA functions
main_data = read.csv("main_data.csv")
# Define your data subsets (replace 'your_data' with actual dataset name)
Var_x1_x6 <- main_data[, 1:6]
Var_x7_x12 <- main_data[, 7:12]
Var_x13_x18 <- main_data[, 13:18]
Var_x1_x18 <- main_data[, 1:18]

# Perform PCA on all subsets
pr.out_var_x1_x6 = prcomp(Var_x1_x6, scale = TRUE)
pr.out_var_x7_x12 = prcomp(Var_x7_x12, scale = TRUE)
pr.out_var_x13_x18 = prcomp(Var_x13_x18, scale = TRUE)
pr.out = prcomp(Var_x1_x18, scale = TRUE)

# Check dimensions
dim(pr.out_var_x1_x6$x)

# Extract PCA results
PCA_x1_x6_output <- pr.out_var_x1_x6$x
PCA_x7_x12_output <- pr.out_var_x7_x12$x
PCA_x13_x18_output <- pr.out_var_x13_x18$x

# Combine PCA results
combine_PCA <- cbind(PCA_x1_x6_output, PCA_x7_x12_output)
combine_PCA <- cbind(combine_PCA, PCA_x13_x18_output)
combine_PCA <- cbind(combine_PCA, Y_values_only)

# Write combined results
write.csv(combine_PCA, file = "combined_PCA.csv", row.names = TRUE)

# Create biplot
biplot(pr.out_var_x1_x6, scale = 0)

# Full PCA output with target variable
PCA_X1_X18_output <- cbind(pr.out$x, Y_values_only)
write.csv(PCA_X1_X18_output, file = "PCA_X1_X18.csv", row.names = TRUE)