# Portfolio extension: manufacturer-clustered inference for the original model.
library(tidyverse)
library(sandwich)
d <- read_csv("data/my2025-fuel-consumption-ratings.csv", locale=locale(encoding="ISO-8859-1"), show_col_types=FALSE) |>
  transmute(fuel=`Combined (L/100 km)`, engine=`Engine size (L)`, class=relevel(factor(`Vehicle class`), ref="Compact"), make=Make)
stopifnot(nrow(d)==701, !anyNA(d), n_distinct(d$class)==13)
m <- lm(fuel ~ engine + class, data=d)
G <- n_distinct(d$make)
vc <- list(conventional=vcov(m), HC3=vcovHC(m,type="HC3"), manufacturer_cluster=vcovCL(m,cluster=d$make,type="HC1",cadjust=TRUE))
result <- bind_rows(lapply(names(vc),function(n){
  se <- sqrt(vc[[n]]["engine","engine"]); df <- if(n=="manufacturer_cluster") G-1 else df.residual(m)
  b <- unname(coef(m)["engine"]); q <- qt(.975,df)
  tibble(method=n,estimate=b,se=se,df=df,lower=b-q*se,upper=b+q*se,p=2*pt(-abs(b/se),df))
}))
dir.create("results",showWarnings=FALSE)
write_csv(result,"results/inference_r.csv")
print(result)
