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
  return(mcc)}
