# ANOVA Lesson

## What this does
`aov_lesson.Rmd` is an interactive R tutorial (built with the `learnr` package, so it runs as a
Shiny app rather than knitting to a static document) that walks through how to run and interpret
a one-way ANOVA and a Tukey HSD post-hoc test in R. It uses a real dataset (`data/experiment_data.csv`,
provided by Dr. Grace Kwan) from an experiment on the plant pathogen *Pectobacterium carotovorum*:
lettuce leaves were left uninoculated (`Control`) or inoculated with wild-type bacteria (`Wildtype`)
or a `budB` mutant, and lesion length (`Lesion.mm`) and rot pH were measured over time. The lesson
has the learner filter the data to the 72-hour endpoint, fit `aov(Lesion.mm ~ Treatment)`, interpret
the p-value, run `TukeyHSD()` to see which treatment pairs differ, then repeats the exercise using
`pH` as the outcome variable.

## Course context
Completed for BIO320L (Molecular Biology Lab), Spring 2024, as a self-guided tutorial to learn the
ANOVA and Tukey HSD methods later applied to the student-designed G418 kill curve project
(see `../figure-3/`).

## Requirements
- R with the following packages: `learnr`, `dplyr`, `ggplot2`, `tidyr`
- Because this is a `learnr` tutorial (`runtime: shiny_prerendered`), it is meant to be launched
  with `rmarkdown::run()` or via the "Run Document" button in RStudio — not knit to HTML like a
  normal `.Rmd`.

## How to run
1. Open this `aov-lesson/` folder in RStudio (or set it as your working directory).
2. Open `aov_lesson.Rmd` and click "Run Document" in RStudio, or run
   `rmarkdown::run("aov_lesson.Rmd")` from the console.
3. The lesson reads `data/experiment_data.csv` using a path relative to this folder
   (`read.csv('data/experiment_data.csv')`), so no path changes were needed — it already ran
   correctly as long as it's launched from this directory.

## Notes / known gap
- The original lesson also displayed two static screenshots of R output
  (`images/p-val.png`, `images/tukey1.png`, `images/tukey2.png`) inline via `<img>` tags to show
  where the p-value and Tukey confidence intervals appear in console output. Per the scope of this
  curated repo (code + data only, no images), those image files were not copied here, so those few
  `<img>` references in the lesson text will show as broken images when run. The written text,
  code chunks, exercises, and analysis are otherwise complete and unaffected.
