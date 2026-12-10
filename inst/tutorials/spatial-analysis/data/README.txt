spatial-analysis tutorial data: saved Census Bureau boundary files and one
ACS request

Each file is the result of one request, made once with tigris or tidycensus
and saved so that the tutorial renders without the web. The exact request for
each is recorded, commented, in the tutorial's setup chunk. Students make the
live requests in their own analysis.qmd. Each file is a simple features (sf)
object, saved with xz compression.

ks_mo_counties.rds  counties(c("KS", "MO"), cb = TRUE, year = 2020),
                    transformed to EPSG:8528: the 2020 cartographic
                    boundaries of the 220 counties of Kansas and Missouri.
kc_metro.rds        core_based_statistical_areas(cb = TRUE, year = 2020),
                    filtered to the one row whose NAME includes "Kansas
                    City" and transformed to EPSG:8528: the boundary of the
                    Kansas City, MO-KS metropolitan area.
dallas_raw.rds      get_acs() for median age (B01002_001) by Census tract in
                    Dallas County, Texas, from the 2016-2020 5-year ACS, with
                    geometry = TRUE: 645 tracts, as the request returns
                    them. Students call this dallas_tracts. The setup chunk
                    then makes the dallas_tracts used in most answers, by
                    transforming it to EPSG:32138 and dropping the two
                    tracts with no estimate.
