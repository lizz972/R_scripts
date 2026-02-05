# 01_load_ar6_data.R
# -------------------------------------------
# Load AR6 scenario CSV files for REMIND and GCAM
# -------------------------------------------

# Make sure project setup has been run
# source("00_project_setup.R")  # Uncomment if not already run

# 1. List all CSV files in the data folder
scenario_files <- list.files(path = data_path, pattern = "\\.csv$", full.names = TRUE)
scenario_files

# 2. Read all CSV files into a list
library(readr)

scenario_list <- lapply(scenario_files, read_csv)

# Optional: name each list element by file name
names(scenario_list) <- basename(scenario_files)

# 3. Quick check of data
lapply(scenario_list, head, 3)  # Show first 3 rows of each dataset

# 4. Combine REMIND and GCAM datasets separately (if needed)
# Example: filtering by model column
remind_data <- lapply(scenario_list, function(df) {
  if("model" %in% colnames(df)){
    df %>% filter(model == "REMIND")
  } else df
})

gcam_data <- lapply(scenario_list, function(df) {
  if("model" %in% colnames(df)){
    df %>% filter(model == "GCAM")
  } else df
})

# Optional: check dimensions
sapply(remind_data, dim)
sapply(gcam_data, dim)

# 5. Save combined lists for later scripts
saveRDS(remind_data, file = file.path(data_path, "remind_data_list.rds"))
saveRDS(gcam_data, file = file.path(data_path, "gcam_data_list.rds"))
