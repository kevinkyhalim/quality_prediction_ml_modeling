#attach data
setwd("D:/Documents/FYP")
main_data=read.csv("main_data.csv")
library(class)
library(gmodels)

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

# Normalizing function 
normalize <- function(x) {
  return ((x - min(x)) / (max(x) - min(x))) }

# Removing the Id column from the data frame
main_data=main_data[-1]



# Normalizing the numeric data X1 to X18, therefore transforming all data into a common scale
main_data_normalized = as.data.frame(lapply(main_data[1:18], normalize))

main_data_normalized$Y1 = main_data$Y1

main_data_normalized$Y2 = main_data$Y2

main_data_normalized$Y3 = main_data$Y3
#Addiing back Y1, 2 and 3 into the data frame

error.m1 = rep(0,5)


for (i in 1:5){
  set.seed(i)
  random = sample (nrow(main_data_normalized), 240)
  set.i <- main_data_normalized [random,]
  
  #Create 10 equally size folds
  folds <- cut(seq(1,nrow(main_data)),breaks=10,labels=FALSE)

  
  error.rate = rep(0,10)

for(j in 1:10){
  #Segment your data by fold using the which() function 
  testIndexes <- which(folds==j,arr.ind=TRUE)
  test <- set.i[testIndexes,]
  train <- set.i[-testIndexes,]
  
  test_labels = test[,19]
  train_labels = train[,19]
  
  main_data_test_pred = knn(train = train, test = test, cl = train_labels, k= 15)
  
  cm_test = table(main_data_test_pred, test_labels)
  
  error.rate[j] = 1- sum(diag(cm_test)/sum(cm_test))
  
  
  
}
 
  error.m1[i] = mean(error.rate)
   
}

final_error <- (sum(error.rate)/5)

print(final_error)

