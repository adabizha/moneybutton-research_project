stopifnot(sum(allocate_prizes(c(0,2,3,15,120,400),1:6))==113,
          sum(allocate_prizes(c(2,15,120,400),1:4))==13,
          sum(allocate_prizes(2000,1))==0,
          sum(allocate_prizes(0,1))==100)


stopifnot(identical(allocate_prizes(c(0,0,4,1800,1801),1:5),c(100,10,1,1,0)),
          sum(allocate_prizes(c(4,1800),1:2))==11,
          abs(86399-1)==86398)
