# 02_filter_remind_gcam.R
# -------------------------------------------
# Filter REMIND and GCAM datasets for Paris-aligned scenarios
# Focus on steel and cement sectors
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")

library(dplyr)

# 1. Define Paris-aligned scenarios
paris_scenarios <- c("NDC", "2C", "1.5C")

# 2. Function to filter datasets
filter_scenarios <- function(df_list, model_name){
  lapply(df_list, function(df){
    # Keep only rows matching Paris-aligned scenarios
    if("scenario" %in% colnames(df)){
      df <- df %>% filter(scenario %in% paris_scenarios)
    }
    # Keep only steel and cement sectors
    if("sector" %in% colnames(df)){
      df <- df %>% filter(sector %in% c("Steel", "Cement"))
    }
    df
  })
}

# 3. Apply to REMIND and GCAM lists
remind_filtered <- filter_scenarios(remind_data, "REMIND")
gcam_filtered   <- filter_scenarios(gcam_data, "GCAM")

# 4. Quick check
lapply(remind_filtered, function(df) table(df$scenario))
lapply(gcam_filtered, function(df) table(df$scenario))

# 5. Save filtered data for next steps
saveRDS(remind_filtered, file = file.path(data_path, "remind_filtered.rds"))
saveRDS(gcam_filtered, file = file.path(data_path, "gcam_filtered.rds"))
