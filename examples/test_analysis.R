# test_analysis.R
library(ggplot2)
library(jsonlite)

# 1. Output a single value
cat("Total number of cars in dataset:", nrow(mtcars), "\n\n")

# 2. Statistical Summary
model <- lm(mpg ~ wt, data = mtcars)
cat("Linear Model Summary (mpg ~ wt):\n")
print(summary(model)$coefficients)
cat("\n")

# 3. Computer-friendly JSON output
cat("Top 3 cars (JSON):\n")
cat(toJSON(head(mtcars, 3), pretty = TRUE))
cat("\n\n")

# 4. Visualization
p <- ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  geom_smooth(method = "lm", col = "red") +
  labs(title = "MPG vs Weight", x = "Weight (1000 lbs)", y = "Miles per Gallon")

ggsave("test_plot.png", plot = p, width = 6, height = 4)
cat("Plot saved to: test_plot.png\n")
