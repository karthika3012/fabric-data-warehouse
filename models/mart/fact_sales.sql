{{ config(materialized='view', unique_key='order_number', incremental_strategy='merge') }}

WITH sales AS (
    SELECT
        sd.sls_ord_num    AS order_number,
        pr.product_key    AS product_key,        -- no CAST here
        cu.customer_key   AS customer_key,
        sd.sls_order_dt   AS order_date,
        sd.sls_ship_dt    AS shipping_date,
        sd.sls_due_dt     AS due_date,
        sd.sls_sales      AS sales_amount,
        sd.sls_quantity   AS quantity,
        sd.sls_price      AS price
    FROM {{ ref('stg_sales_details') }} sd
    LEFT JOIN {{ ref('dim_products') }} pr
        ON sd.sls_prd_key = pr.product_number     -- string join is fine
    LEFT JOIN {{ ref('dim_customers') }} cu
        ON sd.sls_cust_id = cu.customer_id
)

SELECT *
FROM sales
WHERE product_key IS NOT NULL
{% if is_incremental() %}
  AND order_date >= (SELECT MAX(order_date) FROM {{ this }})
{% endif %}
