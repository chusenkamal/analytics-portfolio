-- 07_targeting_scorecard.sql
-- Q: If the call center could only call 30% of these customers, which simple, rule-based list
-- (no machine learning, only facts known BEFORE dialling) would catch the most deposits?
-- Each customer gets points; we then rank and keep the top 30%.

WITH scored AS (
    SELECT *,
          (CASE WHEN previous_outcome = 'success' THEN 3 ELSE 0 END)
        + (CASE WHEN channel = 'cellular'       THEN 1 ELSE 0 END)
        + (CASE WHEN age < 25 OR age >= 60      THEN 1 ELSE 0 END)
        + (CASE WHEN job IN ('student', 'retired') THEN 1 ELSE 0 END)
        + (CASE WHEN euribor_3m < 2             THEN 2 ELSE 0 END)
        - (CASE WHEN contacts_this_campaign > 3 THEN 1 ELSE 0 END) AS score
    FROM customers
),
ranked AS (
    SELECT *, PERCENT_RANK() OVER (ORDER BY score DESC, customer_id) AS pct_rank FROM scored
)
SELECT
    CASE WHEN pct_rank < 0.30 THEN 'top 30% (call)' ELSE 'bottom 70% (skip)' END AS list,
    COUNT(*)                                            AS customers,
    SUM(subscribed::INT)                                AS deposits,
    ROUND(100.0 * AVG(subscribed::INT), 1)              AS conversion_pct,
    ROUND(100.0 * SUM(subscribed::INT) / SUM(SUM(subscribed::INT)) OVER (), 1) AS share_of_all_deposits_pct
FROM ranked
GROUP BY 1
ORDER BY 1 DESC;
