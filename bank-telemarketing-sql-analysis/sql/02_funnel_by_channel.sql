-- 02_funnel_by_channel.sql
-- Q: How many customers and how many calls does one new deposit cost, by channel?
-- (Each row is a customer; contacts_this_campaign counts every call made to them.)

SELECT
    channel,
    COUNT(*)                                                           AS customers,
    SUM(contacts_this_campaign)                                        AS calls,
    SUM(subscribed::INT)                                               AS deposits,
    ROUND(100.0 * AVG(subscribed::INT), 1)                             AS conversion_pct,
    ROUND(SUM(contacts_this_campaign) * 1.0 / NULLIF(SUM(subscribed::INT), 0), 1) AS calls_per_deposit
FROM customers
GROUP BY channel
ORDER BY conversion_pct DESC;
