
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Tidycensus Tutorials

<!-- badges: start -->

[![R build
status](https://github.com/PPBDS/tidycensus.tutorials/workflows/R-CMD-check/badge.svg)](https://github.com/PPBDS/tidycensus.tutorials/actions)
<!-- badges: end -->

Package website: <https://ppbds.github.io/tidycensus.tutorials/>

## About this package

**tidycensus.tutorials** is a collection of tutorials, one per chapter,
accompanying [*Analyzing US Census Data: Methods, Maps, and Models in
R*](https://walker-data.com/census-r/) by Kyle Walker. Students work
through each chapter’s ideas in R, using AI to build an analysis in
their own Quarto document. Built with
**[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a
Quarto document rendered to a static web page.

The tutorials use sentences and figures from the book, unaltered, under
its [CC BY-NC-ND 4.0
license](https://creativecommons.org/licenses/by-nc-nd/4.0/). That
material may not be used commercially or shared in altered form.
Everything else in the package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("PPBDS/tidycensus.tutorials", dependencies = TRUE)
```

This also installs the development version of **learnr2** and every
package the tutorials use. Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/). Most of the tutorials
require a free [Census API
key](https://api.census.gov/data/key_signup.html), and each one that
does walks you through installing it.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
`learnr2::run_tutorial()`, providing the short name of the tutorial and
the package name.

    learnr2::run_tutorial(name = "an-introduction-to-tidycensus",
                         package = "tidycensus.tutorials")

- *The United States Census and the R Programming Language*
  (“census-and-r”). Chapter 1: decennial Census counts and how they
  differ from ACS estimates, enumeration units, and Census API endpoints
  and queries, taught through two datasets requested with
  **tidycensus**: every Census block in Benton County, Oregon, which
  shows how blocks, block groups, and tracts nest within a county, and
  California’s counties in the 2000 and 2010 Censuses, ending with plots
  of the Census hierarchy and of county population change.
- *An Introduction to Tidycensus* (“an-introduction-to-tidycensus”).
  Chapter 2: requesting ACS data, the 5-year and 1-year samples and the
  missing estimates that separate them, searching for variable IDs,
  named variables, and tidy and wide tables, ending with plots of
  Mexican-born residents by state and of age and income in Georgia’s
  counties.
- *Wrangling Census Data with Tidyverse Tools*
  (“wrangling-census-data”). Chapter 3: one ACS request for race and
  ethnicity in Arizona’s counties, with a summary variable, normalized
  to percentages and compared group-wise to find the largest group in
  each county; and one request for the population age 65 and up in Salt
  Lake County’s Census tracts, used to see how large ACS margins of
  error are for small groups and how aggregating estimates, with a
  derived margin of error, shrinks them.
- *Exploring US Census Data with Visualization*
  (“census-visualization”). Chapter 4: ranking Maine’s sixteen counties
  by median household income from the 2016-2020 ACS, finding that most
  gaps between neighbouring counties are smaller than their margins of
  error, and showing that with error bars; then taking Utah’s 2019
  population estimates by age and sex, discovering the overlapping age
  groups that must be removed, and building a population pyramid.
- *Census Geographic Data and Applications in R*
  (“census-geographic-data”). Chapter 5: downloading Census Bureau
  boundary files with **tigris** and reading them as simple features,
  taught through two saved datasets: Michigan’s 83 counties in both
  TIGER/Line and cartographic boundary form, where the land and water
  columns and a first map show that TIGER/Line boundaries run far out
  into the Great Lakes; and a low-resolution file of the states, whose
  first map fails because the Aleutian Islands cross the 180 degree
  line, and which is repaired with a projected coordinate reference
  system and then with shifted geometry, ending with a national map that
  shows Alaska at its true size.
- *Mapping Census Data with R* (“mapping-census-data”). Chapter 6:
  asking **tidycensus** for geometry along with the data, and choropleth
  mapping, taught through two saved requests: median household income in
  the 206 Census tracts of Washington, DC, from the 2016-2020 ACS, whose
  first **ggplot2** map shows gray tracts that turn out to be five
  missing estimates, beside two tracts top-coded at \$250,001 and many
  margins of error more than half their estimates, ending with a map on
  a sequential palette; and the 2020 decennial counts of five racial and
  ethnic groups in Hennepin County, Minnesota, mapped as percentages
  with **tmap**, where default, quantile, and Jenks classes tell three
  different stories about the same numbers, ending with small multiples
  of all five groups.
- *Spatial Analysis with US Census Data* (“spatial-analysis”). Chapter
  7: using **sf** to work out which counties of Kansas and Missouri make
  up the Kansas City metropolitan area, and discovering that a spatial
  subset by intersection returns 32 counties where the metropolitan area
  has 14, because it keeps every neighbor that touches the boundary,
  which the “within” predicate fixes; then using **spdep** on median age
  by Census tract in Dallas County, Texas: neighbors, spatial weights,
  the spatial lag, Moran’s *I*, and a map of local Gi\* hot spots that
  shows where the county’s older and younger neighborhoods cluster.
- *Modeling US Census Data* (“modeling-census-data”). Chapter 8:
  measuring segregation with the dissimilarity index from the
  **segregation** package, using 2015-2019 ACS counts of four racial and
  ethnic groups in the Census tracts of California’s eight most populous
  counties, and finding that a county has no single rank; then one wide
  ACS request, with geometry, for the tracts of the Dallas-Fort Worth
  area, in which the median year built turns out to hold codes rather
  than years in 35 tracts, repaired before fitting a linear model of the
  log of median home value, whose residuals have a Moran’s *I* of 0.17
  and are mapped to show why spatial regression exists.
- *Introduction to Census Microdata* (“introduction-to-microdata”).
  Chapter 9: requesting ACS microdata with `get_pums()`, taught through
  two saved requests for Wyoming: the 2019 1-year PUMS, where 5,967 rows
  stand for 578,759 people, counting rows gets the balance of men and
  women backwards, and person and household weights put it right, ending
  with a plot showing that the sample is older than the state; and the
  2015-2019 5-year PUMS with the `PUMA` variable, found in the
  `pums_variables` data dictionary and joined to **tigris** boundaries,
  ending with a map of the share of residents aged 65 and over in
  Wyoming’s five Public Use Microdata Areas.
- *Analyzing Census Microdata* (“analyzing-census-microdata”). Chapter
  10: one request for Mississippi’s cash-renter households from the 2024
  1-year ACS PUMS, tabulated with household weights to find how rent
  burden varies by race/ethnicity and marital status, checked against
  the published ACS count (which it does not match), and mapped by PUMA;
  then the same request with the 80 household replicate weights,
  converted to a survey object with `to_survey()` and analyzed with
  **srvyr**, which gives every estimate a standard error and margin of
  error, shows that the PUMA-level map rests on a couple of dozen
  households per area, and ends with an error-bar plot of rent burden by
  group.
