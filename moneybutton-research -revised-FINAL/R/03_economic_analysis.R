# Run from this directory. Base R, using the supplied daily sample.
d <- read.csv("data/simulated_daily_payouts.csv")
x <- d$total_payout
stopifnot(nrow(d)==10000, all(d$day==seq_along(x)),
          all(rowSums(d[1:5])==x),all(x>=0 & x<=113),
          isTRUE(all.equal(cumsum(x)/seq_along(x), d$running_mean)))

# The daily cost is a scenario, not a historical expense.
impressions <- 10000
other_cost <- 10
ecpm <- 5
profit <- impressions*ecpm/1000-other_cost-x
break_even <- 1000*(mean(x)+other_cost)/impressions
rates <- c(2,3,5,10,15)
economics <- data.frame(ecpm=rates,revenue=10*rates,mean_profit=10*rates-10-mean(x),
  loss_rate=sapply(rates,function(r) mean(10*r-10-x<0)),
  worst_profit=10*rates-10-max(x))
