Perfect! Let’s create a **Master Script**, 
Save this as **`00_run_all.R`** in your `ThesisRscripts` folder:
  
  ---
  
  ```r
# 00_run_all.R
# -------------------------------------------
# Master Script: Run all thesis analysis scripts
# -------------------------------------------

# 1. Project setup
source("00_project_setup.R")

# 2. Load AR6 scenario CSVs
source("01_load_ar6_data.R")

# 3. Filter REMIND and GCAM for Paris-aligned scenarios
source("02_filter_remind_gcam.R")

# 4. Select key variables for Steel & Cement
source("03_select_steel_cement.R")

# 5. Extract Carbon Price trends
source("04_extract_carbon_price.R")

# 6. Extract Secondary Material Share trends
source("05_secondary_material_share.R")

# 7. Compare Carbon Price vs Circularity
source("06_plot_comparisons.R")

# 8. Prepare biodiversity proxy and RQ2 discussion
source("08_rq2_reuse.R")

# 9. Render Quarto HTML presentation
source("09_quarto_setup.R")

cat("✅ All scripts executed successfully. Quarto presentation ready!\n")
```

---
  
  ### ✅ What this Master Script does:
  
  1. Runs all 9 scripts **in the correct order**.
2. Ensures all **data cleaning, plotting, summary tables, and Quarto rendering** are executed sequentially.
3. Produces:
  
  * All **figures** in `figures/`
* All **tables** in `tables/`
* **Export folder** with key files
* **Quarto HTML presentation** for defense
4. Prints a **confirmation message** when finished.

---
  
  💡 **Tip:**
  
  * You can run this in RStudio by clicking **Source** on `00_run_all.R`.
* If you push everything to GitHub, your supervisor can also **run the master script** to reproduce all results exactly.

