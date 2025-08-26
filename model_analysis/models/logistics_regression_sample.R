main_data=read.csv("proj1_data.csv")
attach(main_data)
library ("MASS")
library ("nnet")
library("caret")

#binomial data transformation
Y1.mod = ifelse(Y1 == 1, 0, 1)
Y1.mod = as.factor(Y1.mod)
main_data=data.frame(main_data,Y1.mod)

#MCC code
MCC <- function (cm){
  N = sum(cm)
  S = sum(cm[,1]) / N
  P = sum(cm[1,]) / N
  MCC = ((cm[1,1] / N) - (S*P)) / sqrt(P*S*(1-S)*(1-P))
  return(MCC)
}
error.full = rep(0,5)

mcc.full = rep(0,5)

for (i in 1:5){
  set.seed(i)
  random = sample (nrow(main_data), 240)
  set.i <- main_data [random,]
  
  #Create 10 equally size folds
  folds <- cut(seq(1,nrow(main_data)),breaks=10,labels=FALSE)
  
  error.rate.full  = rep(0,10)
  
  mcc.cv.full  = rep(0,10)
  
  #Perform 10 fold cross validation
  for(j in 1:10){
    #Segment your data by fold using the which() function 
    testIndexes <- which(folds==j,arr.ind=TRUE)
    test <- set.i[testIndexes,]
    train <- set.i[-testIndexes,]
    
    glm.pred.full  = rep(0, 24)
    
    #Use the test and train data partitions however you desire...    
    model1.full  = glm(Y1.mod~X1+X2+X3+X4+X5+X6, data=train, family=binomial)
    
    #Output Predictors
    output.pred.full  = predict(model1.full, test, type="response")
    
    #Response Placeholder
    glm.pred.full [output.pred.full  >.5] = 1
    
    #Output Table
    cm1.full.j  = confusionMatrix(as.factor(glm.pred.full), test$Y1.mod)$table
    
    #Error Rate
    error.rate.full[j] = 1- sum(diag(cm1.full.j)/sum(cm1.full.j))
    
    #MCC
    mcc.cv.full[j] = MCC(cm1.full.j)
  }
  error.full[i] = mean(error.rate.full)
  
  mcc.full[i] = sum(na.omit(mcc.cv.full))/10
}

mean(error.full)

mean(mcc.full)
