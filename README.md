# calling-r Skill for Gemini CLI

A specialized skill for **Gemini CLI** to perform statistical analysis, modeling, data analysis, and data science with `tidyverse`, and data visualization using `ggplot2` in R.

## Features

- **Automated Analysis**: Let Gemini CLI write and execute R scripts for you.
- **Statistical Modeling**: Support for any statistical modeling R supports (e.g., GLMs, mixed-effects models, Bayesian analysis, machine learning) either natively or through additional R packages.
- **Visualization**: Seamlessly create and save `ggplot2` plots.
- **Computer-Friendly Output**: Integrated support for JSON output via `jsonlite` for further processing by other tools or subagents.
- **Dependency Management**: Built-in script to automatically install missing R packages.

## Installation

To install this skill globally (available in any project), run:

```bash
gemini skills install calling-r
```

To install it for a specific project only, use the `--scope workspace` flag:

```bash
gemini skills install calling-r --scope workspace
```

After installation, run `/skills reload` in your interactive Gemini CLI session (or restart the session).

## Usage

Once installed, you can ask Gemini CLI to perform R-based tasks. For example:

- "Analyze the correlation between MPG and Weight in the mtcars dataset and show me the plot."
- "Perform a summary of the linear model for this dataset."
- "Output the top 5 rows of this table in JSON format."

## Project Structure

- `calling-r/`: Source directory for the skill.
  - `SKILL.md`: Core skill definitions and instructions.
  - `scripts/`: Helper scripts for R execution and package management.
  - `references/`: Best practices for R output patterns.
- `examples/`: Sample R scripts demonstrating the skill's capabilities.

## Requirements

- **R** installed on your system.
- Recommended packages: `tidyverse`, `ggplot2`, `jsonlite`, `knitr`.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
