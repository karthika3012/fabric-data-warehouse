{{ config(materialized='table') }}
SELECT
    ID,CAT,SUBCAT,MAINTENANCE
FROM {{ ref('erp_px_cat_g1v2') }};