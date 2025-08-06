{{ config(materialized='view') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY product_number) AS product_key,  -- Surrogate key
    prd_id             AS product_id,
    product_number,
    category_id,
    product_name,
    prd_cost           AS cost,
    prd_line           AS product_line,
    prd_start_dt       AS start_date,
    prd_end_dt         AS end_date
FROM {{ ref('stg_prd_info') }};
