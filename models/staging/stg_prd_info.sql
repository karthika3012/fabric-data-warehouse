{{ config(materialized='table') }}

SELECT
    prd_id,
    prd_key               AS product_number,

    -- Extract category_id from prd_key, assuming format like 'CAT01-0001'
    REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS category_id,

    prd_nm                AS product_name,
    ISNULL(prd_cost, 0)   AS prd_cost,

    CASE
        WHEN UPPER(TRIM(prd_line)) = 'M' THEN 'Mountain'
        WHEN UPPER(TRIM(prd_line)) = 'R' THEN 'Road'
        WHEN UPPER(TRIM(prd_line)) = 'S' THEN 'Other Sales'
        WHEN UPPER(TRIM(prd_line)) = 'T' THEN 'Touring'
        ELSE 'n/a'
    END AS prd_line,

    CAST(prd_start_dt AS DATE) AS prd_start_dt,

    DATEADD(DAY, -1, LEAD(prd_start_dt) OVER (
        PARTITION BY prd_key ORDER BY prd_start_dt
    )) AS prd_end_dt

FROM {{ ref('crm_prd_info') }};
