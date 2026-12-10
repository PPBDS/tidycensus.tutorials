mapping-census-data tutorial data: saved tidycensus requests with geometry

Each file is the result of one request, made once with tidycensus 2.0.0 and
saved so that the tutorial renders without the Census API or the Census
Bureau's boundary files. The exact request for each is recorded, commented,
in the tutorial's setup chunk. Students make the live requests in their own
analysis.qmd. Each file is a simple features (sf) object with the 2020
cartographic boundary (1:500,000) geometry of each tract, saved with xz
compression.

dc_income.rds      get_acs(geography = "tract", variables = "B19013_001",
                   state = "DC", year = 2020, geometry = TRUE): median
                   household income in the 206 Census tracts of the
                   District of Columbia, 2016-2020 5-year ACS. Five tracts
                   have no estimate, and two are top-coded at 250001.
hennepin_race.rds  get_decennial() for the 329 Census tracts of Hennepin
                   County, Minnesota, from the 2020 decennial Census (PL
                   94-171): Hispanic (P2_002N) and non-Hispanic White
                   (P2_005N), Black (P2_006N), Native (P2_007N), and Asian
                   (P2_008N) populations, with total population (P2_001N) as
                   the summary variable, geometry = TRUE, and a percent
                   column added. Long form: 1,645 rows.
