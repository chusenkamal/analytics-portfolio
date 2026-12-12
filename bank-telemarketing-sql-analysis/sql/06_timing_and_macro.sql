-- 06_timing_and_macro.sql
-- Q: Did results move with interest rates? Customers are in time order, so we cut them into
-- 20 equal waves (about 2,060 customers each) and compare conversion with the 3-month Euribor rate.

WITH waves AS (
    SELECT *, NTILE(20) OVER (ORDER BY customer_id) AS wave
    FROM customers
)
SELECT
    wave,
    MIN(month) || ' .. ' || MAX(month)          AS months_seen,  -- alphabetical, for orientation only
    COUNT(*)                                    AS customers,
    ROUND(AVG(euribor_3m), 2)                   AS avg_euribor_3m,
    ROUND(AVG(consumer_confidence), 1)          AS avg_consumer_confidence,
    ROUND(100.0 * AVG(subscribed::INT), 1)      AS conversion_pct
FROM waves
GROUP BY wave
ORDER BY wave;

-- Correlation across the 20 waves
WITH waves AS (
    SELECT NTILE(20) OVER (ORDER BY customer_id) AS wave, euribor_3m, subscribed FROM customers
), agg AS (
    SELECT wave, AVG(euribor_3m) AS eur, AVG(subscribed::INT) AS cr FROM waves GROUP BY wave
)
SELECT ROUND(CORR(eur, cr), 2) AS corr_euribor_vs_conversion FROM agg;
