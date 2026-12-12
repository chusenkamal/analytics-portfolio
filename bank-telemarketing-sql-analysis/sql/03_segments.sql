-- 03_segments.sql
-- Q: Which customer segments convert best, and how large are they?
-- Lift = segment conversion / overall conversion. Segments under 300 customers are hidden as too small.

WITH base AS (
    SELECT AVG(subscribed::INT) AS overall FROM customers
),
banded AS (
    SELECT *,
        CASE
            WHEN age < 25 THEN '18-24'
            WHEN age < 35 THEN '25-34'
            WHEN age < 45 THEN '35-44'
            WHEN age < 60 THEN '45-59'
            ELSE '60+'
        END AS age_band
    FROM customers
),
seg AS (
    SELECT 'age_band' AS dimension, age_band AS segment, COUNT(*) AS customers, AVG(subscribed::INT) AS cr FROM banded GROUP BY 1, 2
    UNION ALL
    SELECT 'job', job, COUNT(*), AVG(subscribed::INT) FROM banded GROUP BY 1, 2
    UNION ALL
    SELECT 'education', education, COUNT(*), AVG(subscribed::INT) FROM banded GROUP BY 1, 2
)
SELECT
    dimension,
    segment,
    customers,
    ROUND(100.0 * customers / SUM(customers) OVER (PARTITION BY dimension), 1) AS share_of_customers_pct,
    ROUND(100.0 * cr, 1)                    AS conversion_pct,
    ROUND(cr / base.overall, 2)             AS lift
FROM seg, base
WHERE customers >= 300
ORDER BY dimension, lift DESC;
