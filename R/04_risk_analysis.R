loss <- -profit
daily <- c(mean=mean(profit), sd=sd(profit), loss_rate=mean(loss>0),
           conditional_loss=mean(loss[loss>0]), VaR=unname(quantile(loss,.95,type=1)),
           ES=mean(head(sort(loss,decreasing=TRUE),500)))
ci <- mean(x)+c(-1,1)*1.96*sd(x)/sqrt(length(x))
set.seed(456,kind="Mersenne-Twister",sample.kind="Rejection")
paths <- replicate(10000,sample(profit,30,replace=TRUE))
closing <- colSums(paths)
reserve <- apply(paths,2,function(p) max(0,-min(cumsum(p))))
monthly <- c(mean=mean(closing),sd=sd(closing),negative=sum(closing<0),
             ever_negative=sum(reserve>0),quantile(reserve,c(.95,.99),type=1))
