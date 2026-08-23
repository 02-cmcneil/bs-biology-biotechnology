# Pre-class Activities

Short R Markdown assignments completed before class sessions, meant to preview a topic ahead of the lecture/lab. These are lighter-weight than the weekend practice sets and focus on one or two specific skills each.

## Files

- **MTH138_Exploring_pbinom().Rmd** — Introduces the binomial cumulative distribution function `pbinom()`: computing "less-than-or-equal", "greater-than", and "between" probabilities for a binomial random variable, applied to a series of coin-flip probability questions. No external data file needed.
- **MTH138 4:1 Pre-class Activity.Rmd** — Introduces `dplyr::mutate()` for creating new variables: unit conversions (inches to cm), turning a quantitative variable into a categorical one with `ifelse()`, and combining multiple new variables before visualizing them with `ggplot2` boxplots. Uses the built-in `iris` and `mtcars` datasets, so no external data file is needed.
- **Mon 4:8 pre-class activity.Rmd** — Reviews the setup for hypothesis tests and confidence intervals for means and percentages (assumptions, terminology), then practices `mutate()` to engineer new variables (acceptance rate, high/low student-to-faculty ratio, cheap/expensive tuition) on a college admissions dataset (`College.csv`) and begins a confidence-interval calculation for acceptance rate.

## Data

The `data/` subfolder contains `College.csv`, the college admissions dataset used by `Mon 4:8 pre-class activity.Rmd`.

## How to run

1. Open the `.Rmd` file in RStudio with this folder (`pre-class-activities/`) as the working directory.
2. Install any packages used if needed: `tidyverse`, `broom`, `DescTools`.
3. Run chunks interactively, or Knit to HTML.
