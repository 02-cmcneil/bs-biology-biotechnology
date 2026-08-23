# Figure 2 — Confluence Over Time (Kill Curve)

## What this does
`BIO320L Figure 2.R` / `BIO320L Figure 2.Rmd` (identical analysis, two formats) read in cell-confluence
measurements collected over an 8-day time course for yeast cells exposed to different concentrations of
the drug G418, and plot a classic "kill curve": mean confluence (%) vs. time, one line per drug
concentration, with 95%-ish error bars (mean ± 2 SD) and points at each measured day.

The raw data (`BIO320L_raw_confluence_table.csv`) has four columns:
- `Concentration` — G418 dose (µg/ml)
- `Replicate` — replicate well/culture number
- `Day` — day of the time course (0, 3, 5, 7)
- `Confluence` — fraction of the culture surface covered by cells (0–1)

The script groups by `Concentration` and `Day`, computes the mean, standard deviation, and a
mean ± 2·SD interval, then plots the result with `ggplot2`.

## Course context
Written for BIO320L (Molecular Biology Lab), Spring 2024. This was part of a student-designed
project testing how different doses of the antibiotic G418 affect yeast cell growth/survival
over time — a dose-response "kill curve" assay.

## Requirements
- R (tested in RStudio)
- `tidyverse` package (for `dplyr`/`ggplot2`; loaded via `library(tidyverse)`)

## How to run
1. Open this `figure-2/` folder in RStudio (or set it as your working directory with
   `setwd("path/to/figure-2")`).
2. Run `BIO320L Figure 2.R` top to bottom, or knit `BIO320L Figure 2.Rmd`.
3. Both read `BIO320L_raw_confluence_table.csv` from the current working directory, so no path
   edits should be needed as long as you're running from inside this folder.

## Notes
- Both the `.R` and `.Rmd` versions are included because the original project kept them side by
  side (the `.R` file is a plain-script copy of the same analysis as the `.Rmd`). They produce the
  same figure.
- The original files hardcoded an absolute path to the CSV (e.g.
  `~/Desktop/BIO320L/figure 2/BIO320L raw confluence table.csv`). This has been changed to a
  relative path (`"BIO320L_raw_confluence_table.csv"`) so the script runs for anyone who opens
  this folder, regardless of username or machine. No analysis logic, statistics, or plot
  aesthetics were changed.
