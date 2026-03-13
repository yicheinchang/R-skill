# scripts/ensure_packages.R
# Ensures required R packages are installed.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) == 0) {
  quit(save = "no", status = 1)
}

packages <- args
new_packages <- packages[!(packages %in% installed.packages()[, "Package"])]

if (length(new_packages)) {
  cat("Installing missing packages:", paste(new_packages, collapse = ", "), "\n")
  install.packages(new_packages, repos = "https://cloud.r-project.org")
} else {
  cat("All required packages are already installed.\n")
}
