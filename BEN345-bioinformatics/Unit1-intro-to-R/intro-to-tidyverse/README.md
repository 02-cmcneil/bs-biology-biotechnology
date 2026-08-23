# Intro to the Tidyverse

## What this does
`1.12_Intro_to_the_Tidyverse.R` walks through a first tour of `dplyr`/tidyverse verbs
using the built-in `iris` dataset: `filter()` to subset rows (species == "virginica",
sepal length > 6), `arrange()` to sort by petal length (descending), and `gather()`
(the older tidyr "wide-to-long" reshaping function, since superseded by `pivot_longer`)
to reshape `iris`'s four measurement columns into a single tidy `TypeofMeasurement` /
`Measurement` pair of columns, written out to `tidy_iris.csv`.

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.12. Based on DataCamp's
"Tidyverse Cheat Sheet for Beginners." Originally an RStudio ("Posit") Cloud project.

## Requirements
- R
- `tidyverse` package (specifically `dplyr` and `tidyr`)
- `datasets` (base R, ships with R)

## How to run
Run `1.12_Intro_to_the_Tidyverse.R` top to bottom. It uses the built-in `iris` dataset
(no external file needed) and writes `tidy_iris.csv` to this folder.

## Notes
- No source file was ever exported from Posit Cloud for this project (only an empty
  `.Rhistory` and project metadata). This content was recovered from RStudio's
  unsaved-editor-buffer cache. It uses only the built-in `iris` dataset, so no path
  fixes were needed.
