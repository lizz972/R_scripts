 R Snippets for Carbon Markets & Circularity Thesis

Thesis: *Carbon Markets and Circularity Indicators: What Moves Emissions and Pricing?*  

This repository contains all R scripts used in my thesis workflow. The scripts are modular and numbered to allow easy execution in order. Each script is linked below for direct download or raw view on GitHub.

---

## Folder & Script Overview

> **Note:** Links point to the raw `.R` file on GitHub for direct viewing/downloading.

| Script | Purpose | Link |
|--------|---------|------|
| `00_project_setup.R` | Load packages, set working directory, define paths | [Download/View](https://github.com/lizz972/R_scripts/raw/main/00_project_setup.R) |
| `01_load_ar6_data.R` | Load AR6 scenario CSV files (REMIND & GCAM) | [Download/View](https://github.com/lizz972/R_scripts/raw/main/01_load_ar6_data.R) |
| `02_filter_remind_gcam.R` | Filter data to REMIND & GCAM models, select Paris-aligned scenarios | [Download/View](https://github.com/lizz972/R_scripts/raw/main/02_filter_remind_gcam.R) |
| `03_select_steel_cement.R` | Focus on steel and cement sector variables | [Download/View](https://github.com/lizz972/R_scripts/raw/main/03_select_steel_cement.R) |
| `04_extract_carbon_price.R` | Extract and plot carbon prices over time | [Download/View](https://github.com/lizz972/R_scripts/raw/main/04_extract_carbon_price.R) |
| `05_secondary_material_share.R` | Extract secondary material/circularity indicators | [Download/View](https://github.com/lizz972/R_scripts/raw/main/05_secondary_material_share.R) |
| `06_plot_comparisons.R` | Visualize carbon price vs circularity trends | [Download/View](https://github.com/lizz972/R_scripts/raw/main/06_plot_comparisons.R) |
| `07_export_results.R` | Export figures and summary tables for thesis | [Download/View](https://github.com/lizz972/R_scripts/raw/main/07_export_results.R) |
| `08_rq2_reuse.R` | Select scenarios for qualitative biodiversity discussion (RQ2) | [Download/View](https://github.com/lizz972/R_scripts/raw/main/08_rq2_reuse.R) |
| `09_quarto_setup.R` | Example code for embedding snippets in Quarto HTML | [Download/View](https://github.com/lizz972/R_scripts/raw/main/09_quarto_setup.R) |
| `10_session_info.R` | Save R session info for reproducibility | [Download/View](https://github.com/lizz972/R_scripts/raw/main/10_session_info.R) |

---

## How to Use

1. **Clone this repository**:

```bash
git clone https://github.com/YOUR_USERNAME/R_scripts.git
````

2. Open scripts in **RStudio** or any text editor.
3. Run scripts **in order (00 → 10)** to reproduce analysis.
4. Ensure dependencies are installed:

```r
install.packages(c("tidyverse", "readr", "lubridate", "ggplot2", "knitr"))
```

5. Place your data CSVs in `/data/` or update paths in `00_project_setup.R`.

---

## Notes for Supervisors / Reviewers

* Scripts are **numbered and modular** for clarity.
* Workflow follows thesis chapters:
*RQ1: Carbon pricing & circularity → RQ2: Biodiversity qualitative discussion.
* Figures and summary tables are generated in `/figures/` and `/data/summary_table.csv`.
* Click any link above to download or view the raw script directly.

---

> Tip: For running the workflow, **open scripts in RStudio**, set your working directory to the repo folder, and run them sequentially.


1. Replace all `YOUR_USERNAME` in the links with your **GitHub username**.  
2. Make sure your `.R` scripts are already **pushed to the `main` branch** of the repo.  
3. GitHub will automatically serve the raw files through the `/raw/main/` URLs.  

---

If you want, I can **also make a version of this README that automatically shows all script links in a “clickable list” style** like buttons, which looks extra nice for a defense presentation.  

Do you want me to do that next?
```
