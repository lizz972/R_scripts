
# 04_extract_carbon_price.R
# -------------------------------------------
# Extract and visualize carbon price trends
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R")
# source("01_load_ar6_data.R")
# source("02_filter_remind_gcam.R")
# source("03_select_steel_cement.R")

library(dplyr)
library(ggplot2)
library(lubridate)

# 1. Load tidy dataset (if not already in environment)
combined_file <- file.path(data_path, "combined_tidy_steel_cement.rds")
combined_tidy <- readRDS(combined_file)

# 2. Quick summary of carbon prices
summary(combined_tidy$carbon_price)

# 3. Carbon price over time by model, scenario, and sector
carbon_price_plot <- combined_tidy %>%
  ggplot(aes(x = year, y = carbon_price, color = scenario, linetype = model)) +
  geom_line(size = 1.2) +
  facet_wrap(~sector) +
  labs(
    title = "Carbon Price Trends in Steel and Cement",
    x = "Year",
    y = "Carbon Price (USD/tCO2)",
    color = "Scenario",
    linetype = "Model"
  ) +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom")

# 4. Show plot in RStudio
print(carbon_price_plot)

# 5. Save plot as PNG
ggsave(
  filename = file.path(figures_path, "carbon_price_trends.png"),
  plot = carbon_price_plot,
  width = 10,
  height = 6
)
```

---
  
  ### ✅ What this snippet does:
  
  1. Loads the **combined tidy dataset** created in `03_select_steel_cement.R`.
2. Prints a **summary of carbon prices**.
3. Creates a **line plot** of carbon prices over time:
  
  * Colored by scenario (`NDC`, `2C`, `1.5C`)
* Different line types for models (`REMIND` vs `GCAM`)
* Facets by **sector** (Steel vs Cement)
4. Prints the plot in RStudio.
5. Saves the plot as a **PNG** in the `figures` folder.

---
  
