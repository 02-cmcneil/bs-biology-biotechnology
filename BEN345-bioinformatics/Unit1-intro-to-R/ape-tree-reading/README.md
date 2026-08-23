# Reading and Formatting Phylogenetic Trees with ape

## What this does
`1.11_Use_Ape_to_Read_in_Example_Tree_Data_Make_Formatted_Tree.R` uses the `ape`
package to read a Newick-format phylogenetic tree (`example.nwk`), reroot it on a
reference genome tip, and produce three increasingly formatted plots: a plain tree
with node labels, a rectangular tree with tips/edges colored and renamed by sample
group (Utah vs. Spain sequences vs. reference), and fan/radial-style circular trees of
the same colored, relabeled tree. The example data represents COVID-19 genome
sequences from different collection sites/dates.

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.11, as prep for a Unit 4
project on building a phylogenetic tree from the student's own sequence data.
Originally an RStudio ("Posit") Cloud project.

## Requirements
- R
- `ape` package

## How to run
1. Open this folder in RStudio (or set it as your working directory).
2. Run `1.11_Use_Ape_to_Read_in_Example_Tree_Data_Make_Formatted_Tree.R` top to bottom.
   It reads `example.nwk` from this folder and produces plots in the R graphics
   device (nothing is written to disk).

## Notes
- No source file was ever exported from Posit Cloud for this project (only an empty
  `.Rhistory` and project metadata). This content was recovered from RStudio's
  unsaved-editor-buffer cache. It already used a relative, bare filename
  (`'example.nwk'`), so no path fixes were needed.
