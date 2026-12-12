-- 05_previous_customers.sql
-- Q: How much better do people who said yes in an earlier campaign convert, and how recent must it be?

SELECT
    previous_outcome,
    CASE
        WHEN days_since_last_campaign IS NULL THEN 'never contacted'
        WHEN days_since_last_campaign <= 7   THEN '0-7 days'
        WHEN days_since_last_campaign <= 14  THEN '8-14 days'
        ELSE '15+ days'
    END                                         AS recency,
    COUNT(*)                                    AS customers,
    ROUND(100.0 * AVG(subscribed::INT), 1)      AS conversion_pct
FROM customers
GROUP BY 1, 2
HAVING COUNT(*) >= 50
ORDER BY conversion_pct DESC;
