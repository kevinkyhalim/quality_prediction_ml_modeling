#attach data
setwd("D:/Documents/FYP")
main_data=read.csv("main_data.csv")
attach(main_data)
library(e1071)

#make tables for each different subset
table1 = main_data[,c(2:7,20)]
table2 = main_data[,c(2:19,20)]
table3 = main_data[,c(8:13,21)]
table4 = main_data[,c(2:19,21)]
table5 = main_data[,c(14:19,22)]
table6 = main_data[,c(2:19,22)]

table1$Y1 = as.factor(table1$Y1)
table2$Y1 = as.factor(table2$Y1)
table3$Y2 = as.factor(table3$Y2)
table4$Y2 = as.factor(table4$Y2)
table5$Y3 = as.factor(table5$Y3)
table6$Y3 = as.factor(table6$Y3)

array.error.linear.1 = rep(0,5)
array.error.linear.2 = rep(0,5)
array.error.linear.3 = rep(0,5)
array.error.linear.4 = rep(0,5)
array.error.linear.5 = rep(0,5)
array.error.linear.6 = rep(0,5)

array.error.radial.1 = rep(0,5)
array.error.radial.2 = rep(0,5)
array.error.radial.3 = rep(0,5)
array.error.radial.4 = rep(0,5)
array.error.radial.5 = rep(0,5)
array.error.radial.6 = rep(0,5)

array.MCC.linear.1 = rep(0,5)
array.MCC.linear.2 = rep(0,5)
array.MCC.linear.3 = rep(0,5)
array.MCC.linear.4 = rep(0,5)
array.MCC.linear.5 = rep(0,5)
array.MCC.linear.6 = rep(0,5)

array.MCC.radial.1 = rep(0,5)
array.MCC.radial.2 = rep(0,5)
array.MCC.radial.3 = rep(0,5)
array.MCC.radial.4 = rep(0,5)
array.MCC.radial.5 = rep(0,5)
array.MCC.radial.6 = rep(0,5)

#MCC function for multi-class
MCC <- function(cm){
  #The confusion matrix at input is given by matrix cm
  mcc_numerator=0
  # limits klm=1 TO n SUM(ckk.cml - clk.ckm)
  for (k in 1:4){
    for (l in 1:4){
      for (m in 1:4){
        a = (cm[k,k] *cm[m,l])-(cm[l,k]*cm[k,m])
        mcc_numerator=mcc_numerator+a
      }
    }
  }
  
  mcc_denominator_1=0
  for (k in 1:4){
    mcc_den_1_part1=0
    for (l in 1:4){
      mcc_den_1_part1= mcc_den_1_part1+cm[l,k]
    }
    mcc_den_1_part2=0;
    for (f in 1:4){
      if (f != k){
        for (g in 1:4){
          mcc_den_1_part2= mcc_den_1_part2+cm[g,f]
        }
      }
    }
    mcc_denominator_1=(mcc_denominator_1+(mcc_den_1_part1*mcc_den_1_part2))
  }
  mcc_denominator_2=0
  for (k in 1:4){
    mcc_den_2_part1=0
    for (l in 1:4){
      mcc_den_2_part1= mcc_den_2_part1+cm[k,l]
    }
    mcc_den_2_part2=0
    for (f in 1:4){
      if (f !=k){
        for (g in 1:4){
          mcc_den_2_part2= mcc_den_2_part2+cm[f,g]
        }
      }
      mcc_denominator_2=(mcc_denominator_2+(mcc_den_2_part1*mcc_den_2_part2))
    }
  }
  
  mcc = (mcc_numerator)/((mcc_denominator_1^0.5)*(mcc_denominator_2^0.5))
  return(mcc)
}

#-------------------------------------
#Model1
for (i in 1:5) {
  set.seed(i)
  train = sample(240,200)
  #Linear
  tune.m1.1 = tune (svm, Y1~X1+X2+X3+X4+X5, data=table1[train,], kernel="linear", cost=seq(0.001,10, length=50))
  tune.m1.1
  true.m1.1=table1[-train,"Y1"]
  pred.m1.1=predict(tune.m1.1$best.model, newdata=table1[-train,])
  cmatrix.m1.1 = table(pred.m1.1, true.m1.1)
  cmatrix.m1.1
  array.error.linear.1 [i] = 1- (sum(diag(cmatrix.m1.1)/sum(cmatrix.m1.1)))
  array.MCC.linear.1 [i] = MCC(cmatrix.m1.1)
  
  #Radial 
  tune.m1.2 = tune (svm, Y1~X1+X2+X3+X4+X5, data=table1[train,], kernel="radial", ranges=list(gamma = 1.5^(-20:10), cost = 2^(-10:10)))
  tune.m1.2
  true.m1.2=table1[-train,"Y1"]
  pred.m1.2=predict(tune.m1.2$best.model, newdata=table1[-train,])
  cmatrix.m1.2 = table(pred.m1.2, true.m1.2)
  cmatrix.m1.2
  array.error.radial.1[i] = 1- (sum(diag(cmatrix.m1.2)/sum(cmatrix.m1.2)))
  array.MCC.radial.1 [i]  = MCC(cmatrix.m1.2)
}
#------------------------------------------
##Model2
  for (i in 1:5){
    set.seed(i)
  #Linear
  train=sample(240,200)
  tune.m2.1 = tune (svm, Y1~X1+X4+X5+X7+X13+X15+X17, data=table2[train,], kernel="linear", cost=seq(0.001,10, length=50))
  tune.m2.1
  true.m2.1=table2[-train,"Y1"]
  pred.m2.1=predict(tune.m2.1$best.model, newdata=table2[-train,])
  cmatrix.m2.1 = table(pred.m2.1, true.m2.1)
  cmatrix.m2.1
  array.error.linear.2[i] = 1- (sum(diag(cmatrix.m2.1)/sum(cmatrix.m2.1)))
  array.MCC.linear.2[i]   = MCC(cmatrix.m2.1)
  
  #Radial 
  train=sample(240,200)
  tune.m2.2 = tune (svm, Y1~X1+X4+X5+X7+X13+X15+X17, data=table2[train,], kernel="radial", ranges=list(gamma = 1.5^(-20:10), cost = 2^(-10:10)))
  tune.m2.2
  true.m2.2=table2[-train,"Y1"]
  pred.m2.2=predict(tune.m2.2$best.model, newdata=table2[-train,])
  cmatrix.m2.2 = table(pred.m2.2, true.m2.2)
  cmatrix.m2.2
  array.error.radial.2[i] = 1- (sum(diag(cmatrix.m2.2)/sum(cmatrix.m2.2)))
  array.MCC.radial.2[i]   = MCC(cmatrix.m2.2)
}
  Error.linear.2 = mean(array.error.linear.2)
  Error.radial.2 = mean(array.error.radial.2)
  MCC.linear.2 = sum(na.omit(array.MCC.linear.2))/5
  MCC.radial.2 = sum(na.omit(array.MCC.radial.2))/5
  Error.linear.2
  Error.radial.2
  MCC.linear.2
  MCC.radial.2
#----------------------------------
##Model 3
  for (i in 1:5){
    set.seed(i)
    #Y2~X7+X8+X9+X10+X11+X12
  #Linear
  train=sample(240,200)
  tune.m3.1 = tune (svm, Y2~X7+X8+X9+X10, data=table3[train,], kernel="linear", cost=seq(0.001,10, length=50))
  tune.m3.1
  true.m3.1=table3[-train,"Y2"]
  pred.m3.1=predict(tune.m3.1$best.model, newdata=table3[-train,])
  cmatrix.m3.1 = table(pred.m3.1, true.m3.1)
  cmatrix.m3.1
  array.error.linear.3[i] = 1- (sum(diag(cmatrix.m3.1)/sum(cmatrix.m3.1)))
  array.MCC.linear.3[i]   = MCC(cmatrix.m3.1)
  
  #Radial 
  train=sample(240,200)
  tune.m3.2 = tune (svm, Y2~X7+X8+X9+X10, data=table3[train,], kernel="radial", ranges=list(gamma = 1.5^(-20:10), cost = 2^(-10:10)))
  tune.m3.2
  true.m3.2=table3[-train,"Y2"]
  pred.m3.2=predict(tune.m3.2$best.model, newdata=table3[-train,])
  cmatrix.m3.2 = table(pred.m3.2, true.m3.2)
  cmatrix.m3.2
  array.error.radial.3[i] = 1- (sum(diag(cmatrix.m3.2)/sum(cmatrix.m3.2)))
  array.MCC.radial.3[i]   = MCC(cmatrix.m3.2)
  }
  
  Error.linear.3 = mean(array.error.linear.3)
  Error.radial.3 = mean(array.error.radial.3)
  MCC.linear.3 = sum(na.omit(array.MCC.linear.3))/5
  MCC.radial.3 = sum(na.omit(array.MCC.radial.3))/5
  Error.linear.3
  Error.radial.3
  MCC.linear.3
  MCC.radial.3
#------------------------------------
##Model 4
  for (i in 1:5){
    set.seed(i)
    #Y2~.
  #Linear
  train=sample(240,200)
  tune.m4.1 = tune (svm, Y2~X1+X5+X6+X7+X10+X15+X17, data=table4[train,], kernel="linear", cost=seq(0.001,10, length=50))
  tune.m4.1
  true.m4.1=table4[-train,"Y2"]
  pred.m4.1=predict(tune.m4.1$best.model, newdata=table4[-train,])
  cmatrix.m4.1 = table(pred.m4.1, true.m4.1)
  cmatrix.m4.1
  array.error.linear.4[i] = 1- (sum(diag(cmatrix.m4.1)/sum(cmatrix.m4.1)))
  array.MCC.linear.4[i]   = MCC(cmatrix.m4.1)
  
  #Radial 
  train=sample(240,200)
  tune.m4.2 = tune (svm, Y2~X1+X5+X6+X7+X10+X15+X17, data=table4[train,], kernel="radial", ranges=list(gamma = 1.5^(-20:10), cost = 2^(-10:10)))
  tune.m4.2
  true.m4.2=table4[-train,"Y2"]
  pred.m4.2=predict(tune.m4.2$best.model, newdata=table4[-train,])
  cmatrix.m4.2 = table(pred.m4.2, true.m4.2)
  cmatrix.m4.2
  array.error.radial.4[i] = 1- (sum(diag(cmatrix.m4.2)/sum(cmatrix.m4.2)))
  array.MCC.radial.4[i]   = MCC(cmatrix.m4.2)
  }
  Error.linear.4 = mean(array.error.linear.4)
  Error.radial.4 = mean(array.error.radial.4)
  MCC.linear.4 = sum(na.omit(array.MCC.linear.4))/5
  MCC.radial.4 = sum(na.omit(array.MCC.radial.4))/5
  Error.linear.4
  Error.radial.4
  MCC.linear.4
  MCC.radial.4
  
#-----------------------------------------------
##Model5
  for (i in 1:5){
    set.seed(i)
    #Y3~X13-X18
  #Linear
  train=sample(240,200)
  tune.m5.1 = tune (svm, Y3~X13+X14+X15+X17, data=table5[train,], kernel="linear", cost=seq(0.001,10, length=50))
  tune.m5.1
  true.m5.1=table5[-train,"Y3"]
  pred.m5.1=predict(tune.m5.1$best.model, newdata=table5[-train,])
  cmatrix.m5.1 = table(pred.m5.1, true.m5.1)
  cmatrix.m5.1
  array.error.linear.5[i] = 1- (sum(diag(cmatrix.m5.1)/sum(cmatrix.m5.1)))
  array.MCC.linear.5[i]   = MCC(cmatrix.m5.1)
  
  #Radial 
  tune.m5.2 = tune (svm, Y3~X13+X14+X15+X17, data=table5[train,], kernel="radial", ranges=list(gamma = 1.5^(-20:10), cost = 2^(-10:10)))
  tune.m5.2
  true.m5.2=table5[-train,"Y3"]
  pred.m5.2=predict(tune.m5.2$best.model, newdata=table5[-train,])
  cmatrix.m5.2 = table(pred.m5.2, true.m5.2)
  cmatrix.m5.2
  array.error.radial.5[i] = 1- (sum(diag(cmatrix.m5.2)/sum(cmatrix.m5.2)))
  array.MCC.radial.5[i]   = MCC(cmatrix.m5.2)
}
Error.linear.5 = mean(array.error.linear.5)
Error.radial.5 = mean(array.error.radial.5)
MCC.linear.5 = sum(na.omit(array.MCC.linear.5))/5
MCC.radial.5 = sum(na.omit(array.MCC.radial.5))/5
Error.linear.5
Error.radial.5
MCC.linear.5
MCC.radial.5
#-----------------------------------------
##Model6
  for (i in 1:5){
    set.seed(i)
  #Y3~.
  #Linear
  train=sample(240,200)
  tune.m6.1 = tune (svm, Y3~X1+X2+X4+X5+X6+X7+X8+X9+X14+X15+X17+X18, data=table6[train,], kernel="linear", cost=seq(0.001,10, length=50))
  tune.m6.1
  true.m6.1=table6[-train,"Y3"]
  pred.m6.1=predict(tune.m6.1$best.model, newdata=table6[-train,])
  cmatrix.m6.1 = table(pred.m6.1, true.m6.1)
  cmatrix.m6.1
  array.error.linear.6[i] = 1- (sum(diag(cmatrix.m6.1)/sum(cmatrix.m6.1)))
  array.MCC.linear.6[i]   = MCC(cmatrix.m6.1)
  
  #Radial 
  train=sample(240,200)
  tune.m6.2 = tune (svm, Y3~X1+X2+X4+X5+X6+X7+X8+X9+X14+X15+X17+X18, data=table6[train,], kernel="radial", ranges=list(gamma = 1.5^(-20:10), cost = 2^(-10:10)))
  tune.m6.2
  true.m6.2=table6[-train,"Y3"]
  pred.m6.2=predict(tune.m6.2$best.model, newdata=table6[-train,])
  cmatrix.m6.2 = table(pred.m6.2, true.m6.2)
  cmatrix.m6.2
  array.error.radial.6 [i] = 1- (sum(diag(cmatrix.m6.2)/sum(cmatrix.m6.2)))
  array.MCC.radial.6[i]    = MCC(cmatrix.m6.2)
}
  Error.linear.6 = mean(array.error.linear.6)
  Error.radial.6 = mean(array.error.radial.6)
  MCC.linear.6 = sum(na.omit(array.MCC.linear.6))/5
  MCC.radial.6 = sum(na.omit(array.MCC.radial.6))/5
  Error.linear.6
  Error.radial.6
  MCC.linear.6
  MCC.radial.6

#Error Rate Average
Error.linear.1 = mean(array.error.linear.1)
Error.linear.2 = mean(array.error.linear.2)
Error.linear.3 = mean(array.error.linear.3)
Error.linear.4 = mean(array.error.linear.4)
Error.linear.5 = mean(array.error.linear.5)
Error.linear.6 = mean(array.error.linear.6)

Error.radial.1 = mean(array.error.radial.1)
Error.radial.2 = mean(array.error.radial.2)
Error.radial.3 = mean(array.error.radial.3)
Error.radial.4 = mean(array.error.radial.4)
Error.radial.5 = mean(array.error.radial.5)
Error.radial.6 = mean(array.error.radial.6)

#MCC Average
MCC.linear.1 = sum(na.omit(array.MCC.linear.1))/5
MCC.linear.2 = sum(na.omit(array.MCC.linear.2))/5
MCC.linear.3 = sum(na.omit(array.MCC.linear.3))/5
MCC.linear.4 = sum(na.omit(array.MCC.linear.4))/5
MCC.linear.5 = sum(na.omit(array.MCC.linear.5))/5
MCC.linear.6 = sum(na.omit(array.MCC.linear.6))/5

MCC.radial.1 = sum(na.omit(array.MCC.radial.1))/5
MCC.radial.2 = sum(na.omit(array.MCC.radial.2))/5
MCC.radial.3 = sum(na.omit(array.MCC.radial.3))/5
MCC.radial.4 = sum(na.omit(array.MCC.radial.4))/5
MCC.radial.5 = sum(na.omit(array.MCC.radial.5))/5
MCC.radial.6 = sum(na.omit(array.MCC.radial.6))/5

#output
Error.linear.1
Error.linear.2
Error.linear.3
Error.linear.4
Error.linear.5
Error.linear.6

Error.radial.1
Error.radial.2
Error.radial.3
Error.radial.4
Error.radial.5
Error.radial.6

MCC.linear.1
MCC.linear.2
MCC.linear.3
MCC.linear.4
MCC.linear.5
MCC.linear.6

MCC.radial.1
MCC.radial.2
MCC.radial.3
MCC.radial.4
MCC.radial.5
MCC.radial.6