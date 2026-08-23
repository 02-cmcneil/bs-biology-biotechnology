# Intro to ggplot

## What this does
`1.13_Intro_to_ggplot.R` builds a small synthetic tidy data frame by hand (28 samples
split into two conditions, "A" and "B", each with a numeric value) and plots it as a
`ggplot2` box plot (`geom_boxplot()`) comparing the value distribution between the two
conditions. A first introduction to constructing a tidy data frame and to
`ggplot2`'s grammar-of-graphics syntax (`aes()` + geom layer).

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.13. Originally an RStudio
("Posit") Cloud project.

## Requirements
- R
- `tidyverse` / `ggplot2`

## How to run
Run `1.13_Intro_to_ggplot.R` top to bottom. All data is generated in-script; no
external file is needed.

## Notes
- No source file was ever exported from Posit Cloud for this project (only an empty
  `.Rhistory` and project metadata). This content was recovered from RStudio's
  unsaved-editor-buffer cache. It builds its data in-script, so no path fixes were
  needed.
