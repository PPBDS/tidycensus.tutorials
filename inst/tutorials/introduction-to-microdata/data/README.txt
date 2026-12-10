introduction-to-microdata tutorial data: saved Census Bureau requests

Each file is the result of one request, made once and saved so that the
tutorial renders without the web. The exact request for each is recorded,
commented, in the tutorial's setup chunk. Students make the live requests in
their own analysis.qmd. The Census API returns microdata rows in an order
that changes from one request to the next, so each microdata request is
sorted by SERIALNO and SPORDER. Every file is saved with xz compression.

wy_pums_codes.rds   get_pums() for Wyoming, 2019 1-year ACS PUMS, variables
                    SEX, AGEP and HHT: 5,967 person records with the default
                    SERIALNO, SPORDER, WGTP, PWGTP and ST columns.
wy_pums.rds         The same request with recode = TRUE, which adds the
                    ST_label, HHT_label and SEX_label columns.
wy_age_by_puma.rds  get_pums() for Wyoming, 2015-2019 5-year ACS PUMS,
                    variables PUMA and AGEP: 29,238 person records.
wy_pumas.rds        tigris::pumas(state = "WY", cb = TRUE, year = 2019): the
                    cartographic boundaries of Wyoming's five 2010 PUMAs, a
                    simple features (sf) object.
