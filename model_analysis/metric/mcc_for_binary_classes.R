MCC <- function (cm){
  N = sum(cm)
  S = sum(cm[,1]) / N
  P = sum(cm[1,]) / N
  MCC = ((cm[1,1] / N) - (S*P)) / sqrt(P*S*(1-S)*(1-P))
  return(MCC)
}
