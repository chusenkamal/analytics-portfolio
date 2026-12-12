-- 01_data_quality.sql
-- Before any analysis: size, duplicates, missing values and the "unknown" placeholder.

-- 1a. Row count, subscription rate, and exact duplicate rows
SELECT
    COUNT(*)                                             AS rows_total,
    SUM(subscribed::INT)                                 AS subscribed,
    ROUND(100.0 * AVG(subscribed::INT), 2)               AS subscribe_rate_pct,
    COUNT(*) - (SELECT COUNT(*) FROM (
        SELECT DISTINCT * EXCLUDE (customer_id) FROM customers)) AS duplicate_rows
FROM customers;

-- 1b. Share of "unknown" per categorical column (the dataset's stand-in for NULL)
SELECT 'job' AS col, ROUND(100.0 * AVG((job = 'unknown')::INT), 2) AS unknown_pct FROM customers
UNION ALL SELECT 'marital',            ROUND(100.0 * AVG((marital = 'unknown')::INT), 2)            FROM customers
UNION ALL SELECT 'education',          ROUND(100.0 * AVG((education = 'unknown')::INT), 2)          FROM customers
UNION ALL SELECT 'has_credit_default', ROUND(100.0 * AVG((has_credit_default = 'unknown')::INT), 2) FROM customers
UNION ALL SELECT 'has_housing_loan',   ROUND(100.0 * AVG((has_housing_loan = 'unknown')::INT), 2)   FROM customers
ORDER BY unknown_pct DESC;
