---
name: calling-r
description: Perform statistical analysis, modeling, data analysis, data science with tidyverse, and data visualization using ggplot2 in R.
---

# Calling R

This skill provides a workflow for executing R scripts and interpreting their output for data science, statistics, and visualization.

## Workflow

1.  **Draft R Script**: Write an R script for the task.
2.  **Ensure Packages**: Use `scripts/ensure_packages.R` to install missing dependencies (e.g., `tidyverse`, `jsonlite`).
3.  **Optimize for CLI Output**:
    -   Use `cat()` for simple values.
    -   Use `knitr::kable` or `head()` for tables.
    -   Use `jsonlite::toJSON()` for computer-friendly data.
    -   Use `ggsave()` to save `ggplot2` plots to PNG/PDF.
    -   Reference `references/output-patterns.md` for more details.
4.  **Execute**: Run the script using the `scripts/run_r.sh` helper.
5.  **Review Output**: Examine the stdout/stderr for results or errors.

## Execution

Run the R script from the shell:

```bash
bash scripts/run_r.sh your_analysis.R
```

Ensure dependencies:

```bash
Rscript scripts/ensure_packages.R tidyverse jsonlite
```

## Tips

-   **Libraries**: Always check if required libraries are loaded at the beginning of the script.
-   **File Paths**: When saving plots or data, use absolute paths or relative paths from the workspace root.
-   **Errors**: If the R script fails, `run_r.sh` will capture the error messages for debugging.
