census-and-r tutorial data: saved Census API results

Each file is the result of one request, made once with tidycensus and saved so
that the tutorial renders without the Census API. The exact request for each
is recorded, commented, in the tutorial's setup chunk. Students make the live
requests in their own analysis.qmd.

blocks.rds   Total population (P1_001N) of every Census block in Benton
             County, Oregon, 2020 decennial Census redistricting file, with
             two columns added from the GEOID: tract (its first 11
             characters) and block_group (its first 12).
ca_2010.rds  Total population (P001001) of every county in California, 2010
             decennial Census.
ca_2000.rds  The same request for the 2000 decennial Census.
