library(neuralnet)
setwd("D:/Documents/FYP")
main_data=read.csv("main_data.csv")

# One hot encoding for dependent variable Y``
main_data$Y1 = as.factor(main_data$Y1)
main_data <- cbind(main_data[1:19], class.ind(as.factor(main_data$Y1)))
names(main_data) <- c(names(main_data)[1:19],"l1","l2","l3","l4")


#Determine test result for prediction comparison
testIndexes <- which(folds==j,arr.ind=TRUE)
test <- set.i[testIndexes,]
train <- set.i[-testIndexes,]

original_values = max.col(test[, 20:23])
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

#Set neural network model
model1.full  = neuralnet(l1+l2+l3+l4 ~ X1+X2+X3+X4+X5+X6,
                         data = train,
                         hidden = c(1),
                         act.fct = "logistic",
                         linear.output = FALSE,
                         lifesign = "minimal",
                         stepmax=1e6)

# Compute predictions
output.pred.full1 <- compute(model1.full, test[, c("X1","X2","X3","X4","X5","X6")])

pr.output.pred.full <- output.pred.full1$net.result

output.pred.full = max.col(pr.output.pred.full)

#Output Table
cm.full  = make_cm(output.pred.full, original_values)

error.rate.full = append(error.rate.full,1- (mean(original_values == output.pred.full)))

array.MCC.full  = append(array.MCC.full,MCC(cm.full))
