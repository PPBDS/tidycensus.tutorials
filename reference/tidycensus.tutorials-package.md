# Tutorials for Analyzing US Census Data

The tidycensus.tutorials package provides interactive tutorials on
getting, wrangling, plotting, and mapping US Census Bureau data in R.

## Details

A collection of interactive tutorials, one per chapter, accompanying
*Analyzing US Census Data: Methods, Maps, and Models in R* by Kyle
Walker. Tutorials are built with the learnr2 package: Quarto documents
rendered to static web pages. Students do the work in their own
`analysis.qmd`, using AI, and submit evidence of each step.

## Tutorials

- **The United States Census and the R Programming Language**
  (census-and-r): Chapter 1 — decennial counts, enumeration units and
  how they nest, and what a Census API request is

- **An Introduction to Tidycensus** (an-introduction-to-tidycensus):
  Chapter 2 — ACS requests, the 5-year and 1-year samples, variable
  search, named variables, and tidy and wide tables

- **Wrangling Census Data with Tidyverse Tools**
  (wrangling-census-data): Chapter 3 — summary variables, group-wise
  comparisons, and margins of error for aggregated estimates

- **Exploring US Census Data with Visualization**
  (census-visualization): Chapter 4 — error bars around ACS estimates
  and a population pyramid

- **Census Geographic Data and Applications in R**
  (census-geographic-data): Chapter 5 — tigris boundary files,
  TIGER/Line versus cartographic boundaries, coordinate reference
  systems, and shifted geometry

- **Mapping Census Data with R** (mapping-census-data): Chapter 6 —
  geometry in tidycensus requests, choropleths with ggplot2 and tmap,
  missing estimates, and classification schemes

- **Spatial Analysis with US Census Data** (spatial-analysis): Chapter 7
  — spatial predicates and subsets, neighbors and spatial weights,
  Moran's I, and local hot spots

- **Modeling US Census Data** (modeling-census-data): Chapter 8 — the
  dissimilarity index, a linear model of home values, and spatial
  autocorrelation in its residuals

- **Introduction to Census Microdata** (introduction-to-microdata):
  Chapter 9 — get_pums(), person and household weights, the PUMS data
  dictionary, and PUMAs

- **Analyzing Census Microdata** (analyzing-census-microdata): Chapter
  10 — weighted tabulation of PUMS data, replicate weights, survey
  objects, and margins of error with srvyr

## Running Tutorials

To run a tutorial, use:
`learnr2::run_tutorial(name = "tutorial_name", package = "tidycensus.tutorials")`

## See also

Useful links:

- <https://ppbds.github.io/tidycensus.tutorials/>

- <https://github.com/PPBDS/tidycensus.tutorials>

- Report bugs at <https://github.com/PPBDS/tidycensus.tutorials/issues>

## Author

**Maintainer**: David Kane <dave.kane@gmail.com>
([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]
