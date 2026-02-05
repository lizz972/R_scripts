
# 07_export_results.R
# -------------------------------------------
# Export key figures and tables for thesis and defense
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")
# source("02_filter_remind_gcam.R")
# source("03_select_steel_cement.R")
# source("04_extract_carbon_price.R")
# source("05_secondary_material_share.R")
# source("06_plot_comparisons.R")

library(fs)  # for file management

# 1. Create export folder
export_path <- file.path(getwd(), "export_results")
dir_create(export_path)

# 2. Copy all figures to export folder
figures <- dir_ls(figures_path, regexp = "\\.png$")
file_copy(figures, export_path, overwrite = TRUE)

# 3. Copy all summary tables to export folder
tables <- dir_ls(tables_path, regexp = "\\.csv$")
file_copy(tables, export_path, overwrite = TRUE)

# 4. Optional: list exported files
exported_files <- dir_ls(export_path)
print("Exported files:")
print(exported_files)

# 5. Message for confirmation
cat("All key figures and tables have been exported to:", export_path, "\n")
```

---
  
  ### ✅ What this snippet does:
  
  1. Creates an **`export_results` folder** in your project directory.
2. Copies all **PNG figures** from `figures/` into the export folder.
3. Copies all **CSV summary tables** from `tables/` into the export folder.
4. Prints a **list of exported files** for verification.
5. Confirms completion with a message in the console.

  