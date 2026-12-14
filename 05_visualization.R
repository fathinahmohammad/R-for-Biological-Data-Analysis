# 8 - Data visualization with ggplot2

## Create script 05_visualization.R

# histogram - to see distribution on some variable 

ggplot(df, aes(x = length)) +
  geom_histogram(
    bins = 10,
    fill = "steelblue",
    color = "white"
  ) +
  theme_minimal()


# boxplot - Untuk membandingkan distribution, median dan variability antara treatment groups.

p <- ggplot(
  df,
  aes(x = dose, y = length, fill = supplement)
) +
  geom_boxplot() +
  labs(
    title = "Effect of Vitamin C on Tooth Growth",
    x = "Vitamin C dose (mg/day)",
    y = "Odontoblast length",
    fill = "Supplement"
  ) +
  theme_minimal()

p

p <- ggplot(
  df,
  aes(x = dose, y = length, fill = supplement)
) +
  geom_boxplot() +
  labs(
    title = "Effect of Vitamin C on Tooth Growth",
    x = "Vitamin C dose (mg/day)",
    y = "Odontoblast length",
    fill = "Supplement"
  ) +
  theme_minimal()

p


# bar chart with error bars - to compare mean and standard error

ggplot(
  results,
  aes(x = dose, y = mean, fill = supplement)
) +
  geom_col(position = position_dodge(0.9)) +
  geom_errorbar(
    aes(ymin = mean - se, ymax = mean + se),
    position = position_dodge(0.9),
    width = 0.2
  ) +
  theme_minimal()


# scatterplot

ggplot(ToothGrowth, aes(
  x = dose, y = len, color = supp
)) +
  geom_jitter(width = 0.03, height = 0) +
  theme_minimal()



### save graph on github

dir.create("figures", showWarnings = FALSE)

ggsave(
  "figures/tooth_growth_boxplot.png",
  plot = p,
  width = 8,
  height = 5,
  dpi = 300
)


