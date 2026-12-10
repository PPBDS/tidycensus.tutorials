an-introduction-to-tidycensus tutorial data: saved Census API results

Each file is the result of one request, made once with tidycensus and saved so
that the tutorial renders without the Census API. The exact request for each
is recorded, commented, in the tutorial's setup chunk. Students make the live
requests in their own analysis.qmd.

born_in_mexico.rds      Residents born in Mexico (B05006_150) by state,
                        2016-2020 5-year ACS.
born_in_mexico_1yr.rds  The same variable from the 2019 1-year ACS.
v16.rds                 load_variables(2016, "acs5"): the variables of the
                        2012-2016 5-year ACS Detailed Tables.
ga_tidy.rds             Median household income (B19013_001) and median age
                        (B01002_001) by Georgia county, 2016-2020 5-year ACS,
                        in tidy form.
ga.rds                  The same request with output = "wide".
