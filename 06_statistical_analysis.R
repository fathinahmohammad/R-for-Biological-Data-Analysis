# 9  — Statistical analysis

# Independent t-test
# Bandingkan OJ dan VC pada dosage 0.5 mg/day.


dose05 <- subset(df, dose == "0.5")

t.test(
  length ~ supplement,
  data = dose05
)


# One-way ANOVA
# Bandingkan tiga dosage dalam kumpulan OJ.


oj <- subset(df, supplement == "OJ")

model1 <- aov(length ~ dose, data = oj)

summary(model1)

TukeyHSD(model1)

# Two-way ANOVA

model2 <- aov(
  length ~ dose * supplement,
  data = df
)

summary(model2)


# check assumptions

shapiro.test(residuals(model2))

bartlett.test(
  length ~ interaction(dose, supplement),
  data = df
)

plot(model2)



# Correlation and regression

oj_numeric <- subset(
  ToothGrowth, supp == "OJ"
)

cor(oj_numeric$dose, oj_numeric$len)

model3 <- lm(
  len ~ dose,
  data = oj_numeric
)

summary(model3)


