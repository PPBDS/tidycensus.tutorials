census-geographic-data tutorial data: saved Census Bureau boundary files

Each file is the result of one request, made once with tigris and saved so
that the tutorial renders without the web. The exact request for each is
recorded, commented, in the tutorial's setup chunk. Students make the live
requests in their own analysis.qmd. Each file is a simple features (sf)
object, saved with xz compression.

mi_counties.rds     counties("MI", year = 2020): the 2020 TIGER/Line
                    boundaries of Michigan's 83 counties, which include
                    each county's water area in the Great Lakes.
mi_counties_cb.rds  The same counties from the 2020 cartographic boundary
                    file (cb = TRUE, 1:500,000), clipped to the shoreline.
us_states.rds       states(cb = TRUE, resolution = "20m", year = 2020): the
                    2020 cartographic boundaries, at 1:20,000,000, of the 50
                    states, the District of Columbia, and Puerto Rico.
