06_plot_comparisons.R`**, which compares **carbon price vs secondary material share** for steel and cement — this is your key visualization for RQ1.

---
  
  ```r
# 06_plot_comparisons.R
# -------------------------------------------
# Compare Carbon Price vs Secondary Material Share
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")
# source("02_filter_remind_gcam.R")
# source("03_select_steel_cement.R")
# source("04_extract_carbon_price.R")
# source("05_secondary_material_share.R")

library(dplyr)
library(ggplot2)

# 1. Load tidy dataset
combined_file <- file.path(data_path, "combined_tidy_steel_cement.rds")
combined_tidy <- readRDS(combined_file)

# 2. Scatter plot: Carbon Price vs Secondary Material Share
comparison_plot <- combined_tidy %>%
  ggplot(aes(x = secondary_material_share, y = carbon_price, color = scenario, shape = model)) +
  geom_point(alpha = 0.7, size = 3) +
  geom_smooth(method = "lm", se = FALSE, linetype = "dashed", color = "black") +
  facet_wrap(~sector) +
  labs(
    title = "Carbon Price vs Secondary Material Share",
    x = "Secondary Material Share (%)",
    y = "Carbon Price (USD/tCO2)",
    color = "Scenario",
    shape = "Model"
  ) +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom")

# 3. Show plot in RStudio
print(comparison_plot)

# 4. Save plot as PNG
ggsave(
  filename = file.path(figures_path, "carbon_vs_circularity.png"),
  plot = comparison_plot,
  width = 10,
  height = 6
)

# 5. Optional: calculate correlation by sector and scenario
correlation_table <- combined_tidy %>%
  group_by(sector, scenario) %>%
  summarise(
    correlation = cor(secondary_material_share, carbon_price, use = "complete.obs"),
    .groups = "drop"
  )

# 6. Save correlation table
write_csv(correlation_table, file.path(tables_path, "carbon_vs_circularity_correlation.csv"))
```

---
  
  ### ✅ What this snippet does:
  
  1. Loads your **tidy dataset**.
2. Creates a **scatter plot** of carbon price vs secondary material share:
  
  * Points colored by scenario (`NDC`, `2C`, `1.5C`)
* Different shapes for models (`REMIND` vs `GCAM`)
* Linear trend lines per panel for visual correlation
* Faceted by sector (Steel / Cement)
3. Saves the plot in the `figures` folder.
4. Calculates **Pearson correlation** between secondary material share and carbon price for each sector and scenario.
5. Saves the correlation table in the `tables` folder.


  