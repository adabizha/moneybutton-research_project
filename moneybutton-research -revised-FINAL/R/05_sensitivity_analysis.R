timing <- rbind(uniform=moments(10000),morning=moments(10000,9/S),
                evening=moments(10000,9/S))
sunday <- moments(10000,Fdist(6))
grid <- expand.grid(users=seq(2500,20000,500),ecpm=seq(1,15,.25))
grid$cost <- vapply(grid$users,function(n) moments(n)[1],numeric(1))
grid$profit <- grid$users*grid$ecpm/1000-10-grid$cost
rates <- seq(100,1500)/100
rate_risk <- data.frame(ecpm=rates,loss_probability=vapply(rates,
  function(r) mean(10*r-10-x < -1e-9),numeric(1)))

cost_check <- data.frame(expenses=seq(0,50,5))
cost_check$mean_profit <- 50-cost_check$expenses-mean(x)
cost_check$loss_rate <- sapply(cost_check$expenses,function(o) mean(50-o-x<0))
