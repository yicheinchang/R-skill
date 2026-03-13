#!/bin/bash
# scripts/run_r.sh
# Executes an R script and returns stdout/stderr.

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <r-script-path>"
    exit 1
fi

R_SCRIPT=$1

if [ ! -f "$R_SCRIPT" ]; then
    echo "Error: File $R_SCRIPT not found."
    exit 1
fi

# Run Rscript and capture output
Rscript "$R_SCRIPT" 2>&1
