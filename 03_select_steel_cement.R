# 03_select_steel_cement.R
# -------------------------------------------
# Select key variables for Steel and Cement sectors
# Prepare tidy dataset for analysis
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")
# source("02_filter_remind_gcam.R")

library(dplyr)
library(tidyr)

# 1. Define key variables for analysis
key_vars <- c("year", "scenario", "sector", "carbon_price", "secondary_material_share")

# 2. Function to select key variables and clean data
select_key_vars <- function(df_list){
  lapply(df_list, function(df){
    # Keep only columns that exist in the data
    df <- df %>% select(any_of(key_vars))
    
    # Ensure numeric columns are numeric
    df <- df %>% mutate(
      carbon_price = as.numeric(carbon_price),
      secondary_material_share = as.numeric(secondary_material_share)
    )
    
    # Optional: remove rows with NA in key columns
    df <- df %>% filter(!is.na(carbon_price) & !is.na(secondary_material_share))
    
    df
  })
}

# 3. Apply to filtered REMIND and GCAM datasets
remind_tidy <- select_key_vars(remind_filtered)
gcam_tidy   <- select_key_vars(gcam_filtered)

# 4. Quick check: first 3 rows of each dataset
lapply(remind_tidy, head, 3)
lapply(gcam_tidy, head, 3)

# 5. Combine REMIND & GCAM into single dataset for analysis
combined_tidy <- bind_rows(
  lapply(remind_tidy, function(df) mutate(df, model = "REMIND")),
  lapply(gcam_tidy, function(df) mutate(df, model = "GCAM"))
)

# 6. Save tidy dataset for plotting and analysis
saveRDS(combined_tidy, file = file.path(data_path, "combined_tidy_steel_cement.rds"))

# Optional: write CSV for quick inspection
write_csv(combined_tidy, file.path(data_path, "combined_tidy_steel_cement.csv"))
