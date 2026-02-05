
# 05_secondary_material_share.R
# -------------------------------------------
# Extract and visualize secondary material share (circularity)
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")
# source("02_filter_remind_gcam.R")
# source("03_select_steel_cement.R")

library(dplyr)
library(ggplot2)

# 1. Load tidy dataset (if not already in environment)
combined_file <- file.path(data_path, "combined_tidy_steel_cement.rds")
combined_tidy <- readRDS(combined_file)

# 2. Quick summary of secondary material share
summary(combined_tidy$secondary_material_share)

# 3. Plot secondary material share over time by model, scenario, and sector
secondary_plot <- combined_tidy %>%
  ggplot(aes(x = year, y = secondary_material_share, color = scenario, linetype = model)) +
  geom_line(size = 1.2) +
  facet_wrap(~sector) +
  labs(
    title = "Secondary Material Share Trends in Steel and Cement",
    x = "Year",
    y = "Secondary Material Share (%)",
    color = "Scenario",
    linetype = "Model"
  ) +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom")

# 4. Show plot in RStudio
print(secondary_plot)

# 5. Save plot as PNG
ggsave(
  filename = file.path(figures_path, "secondary_material_trends.png"),
  plot = secondary_plot,
  width = 10,
  height = 6
)

# 6. Optional: create summary table by scenario and sector
summary_table <- combined_tidy %>%
  group_by(model, scenario, sector) %>%
  summarise(
    mean_secondary = mean(secondary_material_share, na.rm = TRUE),
    max_secondary  = max(secondary_material_share, na.rm = TRUE),
    min_secondary  = min(secondary_material_share, na.rm = TRUE),
    .groups = "drop"
  )

# 7. Save summary table
write_csv(summary_table, file.path(tables_path, "secondary_material_summary.csv"))
```

---
  
  ### ✅ What this snippet does:
  
  1. Loads the **combined tidy dataset** (`combined_tidy_steel_cement.rds`).
2. Prints a **summary** of secondary material share values.
3. Creates a **line plot** of secondary material share over time:
  
  * Colored by scenario (`NDC`, `2C`, `1.5C`)
* Line types by model (`REMIND` vs `GCAM`)
* Faceted by sector (Steel / Cement)
4. Saves the plot in your `figures` folder.
5. Creates a **summary table** with mean, max, and min by model, scenario, and sector.
6. Saves the table in your `tables` folder.

