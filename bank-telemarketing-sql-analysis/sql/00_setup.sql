-- 00_setup.sql
-- Load the raw CSV into a clean table with readable column names.
-- Source: UCI Bank Marketing (bank-additional-full), Moro, Cortez & Rita (2014). CC BY 4.0.
-- One row = one customer contacted in the campaign (outcome of the LAST call to them).
-- `campaign` = how many calls that customer got. Rows are in time order (May 2008 to Nov 2010).

CREATE OR REPLACE TABLE customers AS
SELECT
    row_number() OVER ()                AS customer_id,
    age,
    job,
    marital,
    education,
    "default"                           AS has_credit_default,
    housing                             AS has_housing_loan,
    loan                                AS has_personal_loan,
    contact                             AS channel,
    month,
    day_of_week,
    duration                            AS call_seconds,      -- only known AFTER the call: never use it for targeting
    campaign                            AS contacts_this_campaign,
    CASE WHEN pdays = 999 THEN NULL ELSE pdays END AS days_since_last_campaign,
    previous                            AS contacts_before,
    poutcome                            AS previous_outcome,
    "emp.var.rate"                      AS emp_var_rate,
    "cons.price.idx"                    AS cpi,
    "cons.conf.idx"                     AS consumer_confidence,
    euribor3m                           AS euribor_3m,
    "nr.employed"                       AS employees_k,
    CAST(y AS BOOLEAN)                  AS subscribed
FROM read_csv('data/bank-additional-full.csv', delim = ';', header = true);
