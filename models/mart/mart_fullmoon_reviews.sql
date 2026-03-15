{{config(
    materialized='table',
)}}

with fct_reviews AS (
    SELECT * FROM {{ ref('fct_reviews') }}
), full_moon_dates AS (
    SELECT * FROM {{ ref('seed_full_moon_dates') }}
)

select r.*,
        CASE 
            WHEN f.full_moon_date IS NULL THEN 'not full moon'
            ELSE 'full moon'
        END AS full_moon
FROM fct_reviews r
LEFT JOIN full_moon_dates f
    ON r.review_date = DATEADD(DAY, 1, f.full_moon_date)