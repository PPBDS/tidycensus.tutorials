wrangling-census-data tutorial data: saved Census API results

Each file is the result of one request, made once with tidycensus and saved so
that the tutorial renders without the Census API. The exact request for each
is recorded, commented, in the tutorial's setup chunk. Students make the live
requests in their own analysis.qmd.

az_race_counts.rds  Population of six racial and ethnic groups (B03002_003,
                    _004, _005, _006, _007, _012, named White, Black, Native,
                    Asian, HIPI, Hispanic) by Arizona county, 2016-2020 5-year
                    ACS.
az_race.rds         The same request with summary_var = "B03002_001", total
                    population.
salt_lake.rds       Population age 65 and up by age group and sex (B01001_020
                    to _025 and B01001_044 to _049) by Census tract in Salt
                    Lake County, Utah, 2016-2020 5-year ACS.
