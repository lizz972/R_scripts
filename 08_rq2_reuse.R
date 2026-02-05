
# 08_rq2_reuse.R
# -------------------------------------------
# Prepare datasets for qualitative biodiversity discussion (RQ2)
# Focus: link carbon pricing, circularity, and potential pressure on ecosystems
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")
# source("02_filter_remind_gcam.R")
# source("03_select_steel_cement.R")

library(dplyr)

# 1. Load tidy dataset
combined_file <- file.path(data_path, "combined_tidy_steel_cement.rds")
combined_tidy <- readRDS(combined_file)

# 2. Define biodiversity-relevant proxy
# Assume higher secondary material share → lower virgin extraction → lower habitat disturbance
combined_tidy <- combined_tidy %>%
  mutate(
    biodiversity_pressure_proxy = 100 - secondary_material_share
  )
# Here: 100% = highest potential pressure, lower values = lower pressure

# 3. Summarize by scenario, model, and sector
biodiversity_summary <- combined_tidy %>%
  group_by(model, scenario, sector) %>%
  summarise(
    avg_carbon_price = mean(carbon_price, na.rm = TRUE),
    avg_secondary_material = mean(secondary_material_share, na.rm = TRUE),
    avg_biodiversity_pressure = mean(biodiversity_pressure_proxy, na.rm = TRUE),
    .groups = "drop"
  )

# 4. Save table for reference in RQ2 discussion
write_csv(biodiversity_summary, file.path(tables_path, "biodiversity_summary.csv"))

# 5. Optional: quick scatter plot for presentation
library(ggplot2)
biodiv_plot <- biodiversity_summary %>%
  ggplot(aes(x = avg_carbon_price, y = avg_biodiversity_pressure, color = scenario, shape = model)) +
  geom_point(size = 4) +
  facet_wrap(~sector) +
  labs(
    title = "Carbon Price vs Biodiversity Pressure Proxy",
    x = "Average Carbon Price (USD/tCO2)",
    y = "Biodiversity Pressure Proxy (100 - Secondary Material Share)",
    color = "Scenario",
    shape = "Model"
  ) +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom")

# Show plot
print(biodiv_plot)

# Save plot
ggsave(
  filename = file.path(figures_path, "biodiversity_pressure_vs_carbon.png"),
  plot = biodiv_plot,
  width = 10,
  height = 6
)
```

---
  
  ### ✅ What this snippet does:
  
  1. Loads the **combined tidy dataset** for steel and cement.
2. Creates a **biodiversity proxy**:
  
  * `biodiversity_pressure_proxy = 100 - secondary_material_share`
* Higher secondary material share → lower ecosystem pressure.
3. Summarizes **average carbon price, circularity, and biodiversity proxy** by model, scenario, and sector.
4. Saves a **CSV table** for qualitative discussion in RQ2.
5. Optional scatter plot shows relationship between **carbon price and biodiversity pressure** for presentations.

