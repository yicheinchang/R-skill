# R Output Patterns

To ensure Gemini CLI can interpret and present R outputs clearly, follow these patterns.

## Single Values

Use `cat()` to output single values without line numbers:

```r
# Bad
print(mean(data$value))
# [1] 23.5

# Good
cat("Mean value:", mean(data$value), "\n")
# Mean value: 23.5
```

## Tables (Data Frames)

Use `knitr::kable` or `format` to ensure tabular data is readable in the CLI:

```r
library(knitr)
# Output a clean table
kable(head(iris), format = "simple")
```

## Computer-Friendly Output (JSON)

When the data needs to be processed by other tools or subagents, use `jsonlite` to output JSON:

```r
library(jsonlite)
cat(toJSON(head(iris), pretty = TRUE))
```

If `knitr` is not available, use `print()` but limit the number of columns and rows:

```r
print(head(data[, 1:5]))
```

## Visualizations (ggplot2)

Always save plots to a file and mention the file path in the output:

```r
library(ggplot2)
p <- ggplot(mtcars, aes(mpg, wt)) + geom_point()
ggsave("plot.png", plot = p, width = 6, height = 4)
cat("Plot saved to: plot.png\n")
```

## Statistical Summaries

Use `summary()` for models, but wrap it in `capture.output()` if you need to post-process it, or just `print(summary(model))`.

```r
model <- lm(mpg ~ wt, data = mtcars)
print(summary(model))
```
