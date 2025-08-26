#Attach relevant data set
main_data = read.csv("main_data.csv")
attach(main_data)
library (nnet)
library(caret)

main_data$Y1 = as.factor(main_data$Y1)
#MCC code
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
error  = rep(0,5)

MCC  = rep(0,5)

for (i in 1:5){
  set.seed(i)
  random = sample (nrow(main_data), 240)
  set.i <- main_data [random,]
  
  #Create 10 equally size folds
  folds <- cut(seq(1,nrow(main_data)),breaks=10,labels=FALSE)
  
  error.rate = rep(0,10)
  
  array.MCC  = rep(0,10)
  
  #Perform 10 fold cross validation
  for(j in 1:10){
    #Segment your data by fold using the which() function 
    testIndexes <- which(folds==j,arr.ind=TRUE)
    test <- set.i[testIndexes,]
    train <- set.i[-testIndexes,]
    
    #Use the test and train data partitions however you desire...
    
    model1  = multinom(Y1 ~ X1+X2+X3+X4+X5+X6, data = train, Hess=TRUE)
    
    #Output Predictors
    output.pred  = predict(model1, test, type="class")
    
    #Output Table
    cm1  = confusionMatrix(output.pred.full, test$Y1)$table
    
    #Error Rate
    error.rate[j]  = 1- sum(diag(cm1)/sum(cm1))
    
    #MCC
    array.MCC[j]  = MCC(cm1) 
  }
  #Error Rate Average
  error[i]  = mean(error.rate)
  
  #MCC Average
  MCC[i]  = sum(na.omit(array.MCC))/10
}
mean(error)
mean(MCC)
