{{ config(materialized='table') }}
SELECT
    REPLACE(CID, '-', '') AS CID,
    CASE
        WHEN TRIM(CNTRY) = 'DE' THEN 'Germany'
        WHEN TRIM(CNTRY) IN ('US', 'USA') THEN 'United States'
        WHEN TRIM(CNTRY) = '' OR CNTRY IS NULL THEN 'n/a'
        ELSE TRIM(CNTRY)
    END AS CNTRY -- Normalize and Handle missing or blank country codes
FROM {{ ref('erp_loc_a101') }};