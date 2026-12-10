census-visualization tutorial data: saved Census API results

Each file is the result of one request, made once with tidycensus and saved so
that the tutorial renders without the Census API. The exact request for each
is recorded, commented, in the tutorial's setup chunk. Students make the live
requests in their own analysis.qmd.

maine_income.rds  Median household income (B19013_001, named hhincome) by
                  Maine county, 2016-2020 5-year ACS.
maine_pop.rds     Total population (P1_001N, named totalpop) by Maine county,
                  2020 decennial Census, sorted from largest to smallest.
utah.rds          2019 Population Estimates Program characteristics for Utah,
                  by sex and age group, with breakdown labels.
