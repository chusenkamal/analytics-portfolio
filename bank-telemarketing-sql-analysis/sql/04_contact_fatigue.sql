-- 04_contact_fatigue.sql
-- Q: After how many calls in the same campaign does calling again stop paying off?
-- Marginal conversion = deposits from customers whose LAST call was attempt n,
-- divided by everyone who was still being called at attempt n.

WITH by_attempt AS (
    SELECT
        LEAST(contacts_this_campaign, 10) AS attempt,          -- 10 = "10 or more"
        COUNT(*)                          AS customers_ending_here,
        SUM(subscribed::INT)              AS deposits_at_attempt
    FROM customers
    GROUP BY 1
),
survival AS (
    SELECT *,
        SUM(customers_ending_here) OVER (ORDER BY attempt DESC) AS still_called_at_attempt
    FROM by_attempt
)
SELECT
    attempt,
    still_called_at_attempt,
    deposits_at_attempt,
    ROUND(100.0 * deposits_at_attempt / still_called_at_attempt, 2) AS marginal_conversion_pct,
    ROUND(100.0 * SUM(deposits_at_attempt) OVER (ORDER BY attempt)
          / SUM(deposits_at_attempt) OVER (), 1)                    AS cumulative_share_of_deposits_pct
FROM survival
ORDER BY attempt;
