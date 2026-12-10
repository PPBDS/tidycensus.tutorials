modeling-census-data tutorial data: saved Census API results

Each file is the result of one request, made once with tidycensus and saved
so that the tutorial renders without the Census API. The exact request for
each is recorded, commented, in the tutorial's setup chunk. Students make
the live requests in their own analysis.qmd. Both files are saved with xz
compression.

ca_tracts.rds  get_acs() for the 2015-2019 5-year ACS: the non-Hispanic
               white, non-Hispanic Black, non-Hispanic Asian, and Hispanic
               populations (B03002) of the 5,429 Census tracts in
               California's eight most populous counties, in long form,
               without geometry.
dfw_data.rds   get_acs() for the 2016-2020 5-year ACS: ten variables, in
               wide form with geometry (a simple features object), for the
               1,704 Census tracts of eleven counties in the Dallas-Fort
               Worth area of Texas. median_year_builtE holds two codes,
               0 (1939 or earlier) and 18 (2014 or later), in 35 tracts.
