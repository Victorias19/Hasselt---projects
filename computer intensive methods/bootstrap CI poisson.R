x = rpois(n=22,lambda = 2)

lambdahat = mean(x)
lambdahat

#bootstrap estimates
B = 1000
lambdaast = NULL
for (i in 1:B){
  xast = rpois(n=22,lambda = lambdahat)
  lambdaast[i] = mean(xast)
} 

#lower quantile
LQ = quantile(lambdahat-lambdaast, 0.025)

#upper quantile
UQ = quantile(lambdahat-lambdaast, 0.925)

#95% CI
LB = lambdahat-UQ
LB

UB = lambdahat-LQ
UB

