main_data=read.csv("main_data.csv")

library(leaps)
#To automatically create graphs for Rss, adjr2, Cp & BIC
#Make sure to make the reg here as the model SUMMARY
result.plots = function(reg){
  par(mfrow=c(2,2))
  plot(reg$rss,xlab="Number of Variables", ylab="RSS", type="b")
  plot(reg$adjr2,xlab="Number of Variables", ylab="Adjusted RSq", type="b")
  adjr.max = which.max(reg$adjr2)
  points(adjr.max,reg$adjr2[adjr.max], col="red", cex = 2, pch=20)
  plot(reg$cp,xlab="Number of Variables", ylab="Cp", type="b")
  cp.min = which.min(reg$cp)
  points(cp.min,reg$cp[cp.min], col="red", cex = 2, pch=20)
  plot(reg$bic,xlab="Number of Variables", ylab="BIC", type="b")
  bic.min = which.min(reg$bic)
  points(bic.min,reg$bic[bic.min], col="red", cex = 2, pch=20)
}

# Sample subset selection for Y1 with X1-X6
# Y1 subset selection:
#Best Subset, Forward & Backward
regfit.mod1= regsubsets(Y1~X1+X2+X3+X4+X5+X6, data=main_data, nvmax=6)
reg.summary.1 = summary(regfit.mod1)
reg.summary.1
result.plots(reg.summary.1)

#Y1 subset selection through lasso of X1-6
set.seed(1)
x=model.matrix (Y1~X1+X2+X3+X4+X5+X6, data=main_data)[,-1]
y=main_data$Y1
train=sample(1:nrow(x), nrow(x)/2)
test=(-train)
y.test=y[test]
lasso.mod=glmnet(x[train,], y[train], alpha=1, lambda=grid)
plot(lasso.mod)

cv.out=cv.glmnet(x[train,],y[train],alpha=1)
bestlam=cv.out$lambda.min

out=glmnet(x,y,alpha=1,lambda=grid)
lasso.coef=predict(out, type="coefficients", s=bestlam)[1:7,]
lasso.coef
