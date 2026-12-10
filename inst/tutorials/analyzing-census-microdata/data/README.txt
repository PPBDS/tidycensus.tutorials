analyzing-census-microdata tutorial data: saved Census Bureau requests

Each file is the result of one request, made once with tidycensus or tigris
and saved so that the tutorial renders without the web. The exact request for
each is recorded, commented, in the tutorial's setup chunk. Students make the
live requests in their own analysis.qmd.

ms_hh_data.rds       get_pums() for Mississippi, 2024 1-year ACS PUMS: PUMA,
                     GRPIP, RAC1P, HISP and HHT, with recoded labels, for the
                     householder (SPORDER = 1) of each household that rents
                     for cash (TEN = 3). 2,448 rows, 16 columns. xz.
ms_acs.rds           get_acs() for Mississippi, 2024 1-year ACS: B25063_002,
                     the published estimate of renter-occupied housing units
                     paying cash rent. One row.
ms_pumas.rds         pumas("MS", cb = TRUE, year = 2020): the 2020
                     cartographic boundaries of Mississippi's 21 PUMAs (2020
                     definitions), a simple features object. xz.
ms_hh_replicate.rds  The ms_hh_data request with rep_weights = "housing": the
                     same 2,448 households with the 80 household replicate
                     weights WGTP1 to WGTP80. 96 columns. xz.

The Census API returns PUMS rows in an order that changes from request to
request, so both get_pums() results are sorted by SERIALNO before saving.
