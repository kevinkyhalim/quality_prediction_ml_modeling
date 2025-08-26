main_data = read.csv("main_data.csv")
attach(main_data)
# Sample Histogram for the first 6 X variables
#X1
png("X1_Histogram.png", width = 450, height= 380)
X1_hist= hist(X1, main="Distribution of X1", xlab = "X1", xaxt="n",ylim=c(0,250), breaks = 10, col="blue", freq=TRUE)
axis(1, at = X1_hist$breaks, labels = FALSE)
text(x=X1_hist$breaks, y=par()$usr[3]-0.1*(par()$usr[4]-par()$usr[3]), labels=X1_hist$breaks, srt=45, adj=1, xpd=TRUE)
text(X1_hist$mids, X1_hist$counts, labels=X1_hist$counts, adj=c(0.5,-0.3))
dev.off()

#X2
png("X2_Histogram.png", width = 450, height= 380)
X2_hist= hist(X2, main="Distribution of X2", xlab = "X2", xaxt="n",ylim=c(0,250), breaks = 10, col="blue", freq=TRUE)
axis(1, at = X2_hist$breaks, labels = FALSE)
text(x=X2_hist$breaks, y=par()$usr[3]-0.1*(par()$usr[4]-par()$usr[3]), labels=X2_hist$breaks, srt=45, adj=1, xpd=TRUE)
text(X2_hist$mids, X2_hist$counts, labels=X2_hist$counts, adj=c(0.5,-0.3))
dev.off()

#X3
png("X3_Histogram.png", width = 450, height= 380)
X3_hist= hist(X3, main="Distribution of X3", xlab = "X3", xaxt="n",ylim=c(0,250), breaks = 10, col="blue", freq=TRUE)
axis(1, at = X3_hist$breaks, labels = FALSE)
text(x=X3_hist$breaks, y=par()$usr[3]-0.1*(par()$usr[4]-par()$usr[3]), labels=X3_hist$breaks, srt=45, adj=1, xpd=TRUE)
text(X3_hist$mids, X3_hist$counts, labels=X3_hist$counts, adj=c(0.5,-0.3))
dev.off()

#X4
png("X4_Histogram.png", width = 450, height= 380)
X4_hist= hist(X4, main="Distribution of X4", xlab = "X4", xaxt="n",ylim=c(0,250), breaks = 10, col="blue", freq=TRUE)
axis(1, at = X4_hist$breaks, labels = FALSE)
text(x=X4_hist$breaks, y=par()$usr[3]-0.1*(par()$usr[4]-par()$usr[3]), labels=X4_hist$breaks, srt=45, adj=1, xpd=TRUE)
text(X4_hist$mids, X4_hist$counts, labels=X4_hist$counts, adj=c(0.5,-0.3))
dev.off()

#X5
png("X5_Histogram.png", width = 450, height= 380)
X5_hist= hist(X5, main="Distribution of X5", xlab = "X5", xaxt="n",ylim=c(0,250), breaks = 10, col="blue", freq=TRUE)
axis(1, at = X5_hist$breaks, labels = FALSE)
text(x=X5_hist$breaks, y=par()$usr[3]-0.1*(par()$usr[4]-par()$usr[3]), labels=X5_hist$breaks, srt=45, adj=1, xpd=TRUE)
text(X5_hist$mids, X5_hist$counts, labels=X5_hist$counts, adj=c(0.5,-0.3))
dev.off()

#X6
png("X6_Histogram.png", width = 450, height= 380)
X6_hist= hist(X6, main="Distribution of X6", xlab = "X6", xaxt="n",ylim=c(0,250), breaks = 10, col="blue", freq=TRUE)
axis(1, at = X6_hist$breaks, labels = FALSE)
text(x=X6_hist$breaks, y=par()$usr[3]-0.1*(par()$usr[4]-par()$usr[3]), labels=X6_hist$breaks, srt=45, adj=1, xpd=TRUE)
text(X6_hist$mids, X6_hist$counts, labels=X6_hist$counts, adj=c(0.5,-0.3))
dev.off()