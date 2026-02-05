P09_quarto_setup.R`**, which prepares your **R environment to render Quarto HTML** for your defense and shows how to **embed your scripts, plots, and tables**. This is the last piece to make your thesis presentation interactive.

---
  
  ````r
# 09_quarto_setup.R
# -------------------------------------------
# Setup for Quarto HTML output of thesis analysis
# -------------------------------------------

# Make sure previous scripts have been run
# source("00_project_setup.R") to source("08_rq2_reuse.R")

library(quarto)
library(knitr)

# 1. Define Quarto project file (qmd)
quarto_file <- file.path(getwd(), "thesis_presentation.qmd")

# 2. Example: Create minimal Quarto template
cat(
  '---
title: "Carbon Markets & Circularity Thesis"
author: "Liz"
date: "2026-02-05"
format: html
---

# Introduction

This Quarto HTML document demonstrates analysis of carbon pricing, circularity, and biodiversity proxies.

# Carbon Price Trends

```{r carbon_price_plot, echo=FALSE}
# Load plot from 04_extract_carbon_price.R
img_file <- file.path(figures_path, "carbon_price_trends.png")
knitr::include_graphics(img_file)
````

# Secondary Material Share Trends

```{r secondary_plot, echo=FALSE}
img_file <- file.path(figures_path, "secondary_material_trends.png")
knitr::include_graphics(img_file)
```

# Carbon vs Circularity

```{r comparison_plot, echo=FALSE}
img_file <- file.path(figures_path, "carbon_vs_circularity.png")
knitr::include_graphics(img_file)
```

# Biodiversity Proxy (RQ2)

```{r biodiversity_plot, echo=FALSE}
img_file <- file.path(figures_path, "biodiversity_pressure_vs_carbon.png")
knitr::include_graphics(img_file)
```

', file = quarto_file)

# 3. Render Quarto HTML

quarto::quarto_render(input = quarto_file, output_format = "html")

cat("Quarto presentation rendered: thesis_presentation.html\n")

```

---
  
  ### ✅ What this snippet does:
  
  1. Creates a **minimal Quarto `.qmd` file** for your thesis defense.  
2. Embeds **plots generated in previous R scripts** using `knitr::include_graphics()`.  
3. Renders the **HTML output** via `quarto::quarto_render()`.  
4. Produces a **self-contained HTML** you can host on GitHub/Vercel for your defense.  

-