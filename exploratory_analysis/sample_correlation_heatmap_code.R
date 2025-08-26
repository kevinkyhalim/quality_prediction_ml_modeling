setwd("D:/Documents/FYP")
main_data=read.csv("main_data.csv")
attach(main_data)
library("ggplot2")
library(reshape2)

get_lower_tri <- function (cormat){
  cormat[upper.tri(cormat)] <- NA
  return(cormat)
}

get_upper_tri <- function (cormat){
  cormat[lower.tri(cormat)] <- NA
  return(cormat)
}

main_data = main_data[,2:19]
cormat = round(cor(main_data),2)
upper_tri = get_upper_tri(cormat)
upper_tri

melted_cormat = melt(upper_tri, na.rm=TRUE)
ggheatmap = ggplot(data=melted_cormat,aes(Var2, Var1, fill=value))+geom_tile(color="white")+scale_fill_gradient2(low="blue", high = "red", mid = "white", midpoint = 0, limit = c(-1,1), name="Correlation") + theme_minimal()+theme(axis.text.x = element_text(angle=45, vjust = 1, size = 12, hjust = 1)) + coord_fixed()
ggheatmap + geom_text(aes(Var2, Var1, label = value), color="black", size = 2) + ggtitle("Non-Transformed / Unmodified \nVariables Correlation Heatmap")