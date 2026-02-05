# 00_project_setup.R
# -------------------------------------------
# Project setup for Carbon Markets & Circularity Thesis
# Sets working directory, loads required packages, and defines paths
# -------------------------------------------

# 1. Clear workspace
rm(list = ls())  # Remove all objects from environment

# 2. Set working directory
# Change this to your project folder if needed
setwd("~/Desktop/ThesisRscripts")  # <-- Updated to your folder name
getwd()  # Confirm current working directory

# 3. Load required packages
required_packages <- c("tidyverse", "readr", "lubridate", "ggplot2", "knitr")

# Install missing packages
installed_packages <- rownames(installed.packages())
for(pkg in required_packages){
  if(!pkg %in% installed_packages){
    install.packages(pkg)
  }
}

# Load all packages
lapply(required_packages, library, character.only = TRUE)

# 4. Define folder paths
data_path <- file.path(getwd(), "data")       # CSV / input data
figures_path <- file.path(getwd(), "figures") # Output plots
tables_path <- file.path(getwd(), "tables")   # Summary tables

# Create folders if they don't exist
dir.create(data_path, showWarnings = FALSE)
dir.create(figures_path, showWarnings = FALSE)
dir.create(tables_path, showWarnings = FALSE)

# 5. Session info for reproducibility
sessionInfo()
