# Introduction to Boolean Filters

## What this does
`1.9_Introduction_to_Boolean_Filters.Rmd` is a guided exercise in boolean logic in R:
simple `TRUE`/`FALSE` comparisons, string matching with `grepl()`, building a logical
vector by testing each element of a genotype vector for the presence of a minor allele
("G"), and using that logical vector to filter a vector/data frame. It ends with an
unfinished `filteredData <-` assignment and an empty `write.csv()` call — this is a
partially-completed in-class worksheet, not a finished pipeline.

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.9. Originally an RStudio
("Posit") Cloud project.

## Requirements
- R (base only)

## How to run
Open `1.9_Introduction_to_Boolean_Filters.Rmd` in RStudio and step through the chunks
interactively. No external data files are needed. Running the whole file top to bottom
via Knit will error at the final `write.csv()` line and at `logicalvector` (case
mismatch vs. `logicalVector`) — these are left exactly as the student wrote them,
since this is an incomplete practice worksheet rather than a working script.

## Notes
- No source file was ever exported from Posit Cloud for this project (only an empty
  `.Rhistory` and project metadata). This content was recovered from RStudio's
  unsaved-editor-buffer cache, uses no external files, and needed no path fixes.
