# Final Assessment

The capstone assessment for MTH138, applying the semester's statistical toolkit to a real wine-reviews dataset (`reviews.csv` — price, critic score/points, country, variety, and color for a set of wines).

## MTH138 Final Assessment.Rmd

After cleaning the data (removing missing `price`/`points` values) and looking at summary statistics and scatterplots, the analysis works through four research questions:

1. **Correlation and simple linear regression** — Is there a linear relationship between a Malbec wine's critic score (`points`) and its `price`? Runs a correlation hypothesis test (`cor.test`) and fits a linear regression model (`lm`) to quantify the relationship.
2. **One-way ANOVA** — Does mean price differ by wine variety? Checks ANOVA assumptions (sample size, standard deviation spread across groups), removes a variety that fails the assumptions, runs the ANOVA, and follows up with a Tukey HSD post-hoc test to identify which variety pairs differ.
3. **Two-sample t-test** — Does wine color (red vs. white) affect critic score? Runs a one-sided `t.test()`.
4. **Second ANOVA** — Does mean critic score differ by country of origin? Runs ANOVA plus Tukey HSD post-hoc comparisons.

Each section states a null/alternative hypothesis, reports a p-value, and closes with a written conclusion in the student's own words.

## Data

The `data/` subfolder contains `reviews.csv`, the wine-reviews dataset the analysis is built on.

## How to run

1. Open `MTH138 Final Assessment.Rmd` in RStudio with this folder (`final-assessment/`) as the working directory.
2. Install any packages used if needed: `tidyverse`, `broom` (for `tidy()`).
3. Run chunks interactively, or Knit to HTML.
