set_pack <- function (cm){
  start  = Sys.time()
  max    = nrow(cm)
  
  #Preparation sequences & matrix
  count  = rep(0,max)
  
  for(i in 1:max){
    x = cm[i,2]
    y = cm[i,3]
    z = cm[i,4]
    
    for (j in 1:max){
      if(i==j) next()
      else{
        if ((cm[j,2] == x) | (cm[j,3] == y) | (cm[j,4] == z))
        {
          count[i] = count[i] +1
        }
      }
    }
  }
  prune = which.min(count)
  x     = cm[prune,2] 
  y     = cm[prune,3]
  z     = cm[prune,4]
  a     = c(prune)
  for (i in 1 : max){
    if(i == prune) next()
    else{
      if ((cm[i,2] == x) | (cm[i,3] == y) | (cm[i,4] == z)){
        a = c(a, i)
      }
    }
  }
  C  = cm[prune,1]
  cm = cm[-a,]
  
  if (is.null(dim(cm)[1]) == TRUE | dim(cm)[1] == 0){
    return(C)
  }
  else if(dim(cm)[1]==1){
    C=c(C,cm[1,1])
    return(C)
  }
  else{
    C= c(C, set_pack(cm))
    return(C)
  }
}
