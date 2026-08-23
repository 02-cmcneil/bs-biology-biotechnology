# Weekend Practice

Self-directed practice R Markdown files completed outside of class, working through topics as they were introduced in MTH138. These are exploratory data-analysis exercises: reading in data, building summary tables, making visualizations with `ggplot2`, and (starting in the later files) basic probability/binomial-distribution reasoning and sampling distributions.

## Files

- **Week_3_Weekend_Practice.Rmd** — Contingency tables and grouped summary statistics using a Titanic plane-crash-style survival dataset (`plane_crash.csv`) and a salary/outliers dataset (`outliers.csv`). Covers `table()`, `prop.table()`, `addmargins()`, and histograms for spotting outliers.
- **Week_4_Practice_Iris_Data.Rmd** — Exploring the built-in `iris` dataset: summary statistics and boxplots comparing sepal/petal measurements across the three iris species. Uses R's built-in `data(iris)`, so no external data file is required.
- **Week_5_Practice.Rmd** — Working with missing data (`NA`) using the `palmerpenguins` package, plus an introduction to binomial random variables (building a probability mass function data frame and using `pbinom()` to evaluate evidence against a claimed coin-flip probability). Also references `coin_tests20.csv`.
- **table().Rmd** — Practice with `filter()` on a student survey dataset (`students.csv`): filtering by quantitative conditions, text/categorical matching, `%in%`, and logical negation (`!`).
- **week_6_practice.Rmd** — Practice with the `gapminder` package data (life expectancy, GDP per capita, population by country/continent/year) and an introduction to hypothesis testing with the binomial distribution.
- **week_7_practice.Rmd** — Sampling distributions: writing a `for` loop to simulate a sampling distribution of sample percentages, computing empirical/percentile-based confidence intervals, and comparing simulated results to actual population percentages. Uses `US_land_temps.csv` and `state_membership.csv`.
- **Weekend Practice 2.Rmd** — Contingency tables and bar plot types (simple, side-by-side, stacked, 100% stacked) using Titanic passenger data (`titanic.csv`, `titanic2.csv`) and a Boston police stops dataset (`bps2.csv`).

## Data

The `data/` subfolder holds the small CSV files these files read in (copied over from the original course materials): `plane_crash.csv`, `outliers.csv`, `coin_tests20.csv`, `students.csv`, `US_land_temps.csv`, `state_membership.csv`, `titanic.csv`, `titanic2.csv`, `bps2.csv`.

## How to run

1. Open the `.Rmd` file in RStudio with this folder (or `weekend-practice/`) as the working directory, so the relative `data/...` paths resolve correctly.
2. Install any packages used if you don't already have them: `tidyverse`, `palmerpenguins`, `gapminder`.
3. Run chunks interactively, or Knit to HTML.

Note: a few chunks in `week_7_practice.Rmd` and `Weekend Practice 2.Rmd` originally relied on data objects (`state_membership`, `titanic`, `titanic2`, `bps2`) that had already been loaded into the R session from earlier class work rather than from a `read.csv()` call in the file itself. A `read.csv()` line pulling from the local `data/` folder was added (clearly marked with a `NOTE` comment) so each file can run standalone — the statistical analysis, code logic, and answers themselves were left untouched.
