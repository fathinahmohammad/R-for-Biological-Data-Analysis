# 10 - Programming fundamentals

# if  else

p_value <- 0.03

if (p_value < 0.05) {
  print("Reject null hypothesis")
} else {
  print("Fail to reject null hypothesis")
}

# For loop

for (d in levels(df$dose)) {
  print(d)
  print(mean(df$length[df$dose == d]))
}



# custom function

calculate_se <- function(x) {
  sd(x) / sqrt(length(x))
}

calculate_se(df$length)

# apply functions



sapply(df, class)

tapply(
  df$length,
  df$supplement,
  mean
)