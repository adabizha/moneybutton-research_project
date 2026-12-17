stopifnot(sum(grid$profit>0)==1708,abs(mean(x)-20.198)<1e-8,
          sum(closing<0)==16,sum(reserve>0)==3192)
results <- list(counts=table(x),daily=daily,interval=ci,monthly=monthly,
                timing=timing,sunday=sunday,profitable_cells=sum(grid$profit>0))

stopifnot(nrow(grid)==2052, sum(loss>0)==1109, round(mean(closing),2)==589.97,
          all(quantile(reserve,c(.95,.99),type=1)==c(99,163)))
