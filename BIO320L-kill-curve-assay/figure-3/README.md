# Figure 3 — Day 7 Cell Density by Treatment (ANOVA)

## What this does
This folder tests whether final (day 7) cell density differed significantly across the drug-dose
treatment groups, then visualizes the result as a bar chart.

- `BIO320L raw cell densities.csv` — two columns: `Treatment` (G418 concentration group) and
  `Cells_cm2` (measured cell density, cells/cm², on day 7).
- `BIO320L Multi-way ANOVA.Rmd` — an earlier/exploratory pass: loads the data, converts `Treatment`
  to a factor, runs a one-way ANOVA (`aov(Cells_cm2 ~ Treatment)`), and (since it assumes a
  significant result) follows up with a Tukey HSD post-hoc test.
- `BIO320L Figure 3.R` / `BIO320L Figure 3.Rmd` — the final version: loads the data, runs the same
  ANOVA, checks the p-value (p > 0.05, so no Tukey post-hoc test is needed), then plots mean cell
  density per treatment as a color-coded bar chart with mean ± 2 SD error bars.

## Course context
Written for BIO320L (Molecular Biology Lab), Spring 2024, as part of the same student-designed
G418 dose-response ("kill curve") project as Figure 2 — this figure summarizes the endpoint
(day 7) cell density across doses rather than the full time course.

## Requirements
- R (tested in RStudio)
- `tidyverse` (for `dplyr`/`ggplot2`)
- `broom` (for `tidy()`, used to pull the p-value out of the ANOVA output)

## How to run
1. Open this `figure-3/` folder in RStudio (or set it as your working directory).
2. Run `BIO320L Figure 3.R` top to bottom, or knit `BIO320L Figure 3.Rmd`, to reproduce the final
   bar chart and ANOVA result.
3. `BIO320L Multi-way ANOVA.Rmd` can be knit independently to see the exploratory ANOVA + Tukey
   HSD pass; it reads the same `BIO320L raw cell densities.csv` file.

## Notes / known issues
- All three files originally hardcoded absolute file paths (either
  `~/Desktop/BIO320L/figure 3/...` or a full `/Users/collinmcneil/...` path). These have been
  changed to the relative path `"BIO320L raw cell densities.csv"` so the scripts run from this
  folder on any machine. No analysis logic, statistics, or plot aesthetics were changed.
- `BIO320L Multi-way ANOVA.Rmd` originally pointed to a file called
  `"BIO320L Cells per cm2.csv"`, which does not exist anywhere in the original project folder.
  Its column structure (`Treatment`, `Cells_cm2`) is identical to `BIO320L raw cell densities.csv`,
  strongly suggesting this was an earlier name for the same data table before it was renamed for
  the final Figure 3 script. The read path was updated to point to
  `BIO320L raw cell densities.csv` so the file runs; this is a filename fix only, not a change to
  any analysis step.
- `BIO320L Figure 3.R` (the plain-script version) has a pre-existing bug from the original
  coursework: the `aov()` call reads `data = CD` instead of `data = CD_raw`, so `CD` is undefined
  and running the ANOVA line in that file will error. The `.Rmd` version does not have this bug
  (it correctly uses `CD_raw`). Per curation instructions this was left as-is (no logic/variable
  name changes) — use `BIO320L Figure 3.Rmd` as the authoritative, runnable version of this
  analysis.
