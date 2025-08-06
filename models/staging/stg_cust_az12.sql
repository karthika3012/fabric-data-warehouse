{{ config(materialized='table') }}

SELECT
    CASE
        WHEN CID LIKE 'NAS%' THEN SUBSTRING(CID, 4, LEN(CID)) -- Remove 'NAS' prefix if present
        ELSE CID
    END AS CID,

    CASE
        WHEN TRY_CAST(CONVERT(date, CAST(BDATE AS varchar(8)), 112) AS date) > GETDATE()
            THEN NULL
        ELSE TRY_CAST(CONVERT(date, CAST(BDATE AS varchar(8)), 112) AS date)
    END AS BDATE, -- Convert YYYYMMDD to date and check if it's not in the future

    CASE
        WHEN UPPER(TRIM(GEN)) IN ('F', 'FEMALE') THEN 'Female'
        WHEN UPPER(TRIM(GEN)) IN ('M', 'MALE') THEN 'Male'
        ELSE 'n/a'
    END AS GEN -- Normalize gender values
FROM {{ ref('erp_cust_az12') }};
