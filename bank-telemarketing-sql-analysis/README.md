# Which customers should a bank call? A SQL analysis of a 41,188-customer telemarketing campaign

![SQL](https://img.shields.io/badge/SQL-DuckDB%20%7C%20PostgreSQL-2E4BF0) ![Domain](https://img.shields.io/badge/Domain-Banking-1F9D55) ![Rows](https://img.shields.io/badge/Customers-41%2C188-9AA3B2)

I spent five months selling banking products face to face at BNI, where the hardest question every week was *who do I talk to first?* This project asks the same question with data: a European bank's term-deposit telemarketing campaign (41,188 customers, 105,754 calls), analysed end to end in SQL.

**Tools:** SQL (DuckDB, written to be portable to PostgreSQL / BigQuery), Python only to run the queries and draw charts.
**Skills shown:** CTEs, window functions (`SUM OVER`, `NTILE`, `PERCENT_RANK`, `CORR`), funnel and survival-style metrics, segmentation with lift, data-quality checks, turning numbers into an operations recommendation.

## The business question

The call center turns **11.3%** of the customers it calls into term-deposit buyers, after an average of 2.6 calls each. Agent time is the scarce resource. Where should it go, and when should an agent stop calling the same person?

## Findings

| # | Finding | Evidence |
|---|---|---|
| 1 | **Mobile beats landline almost 3x.** Customers reached on mobile convert at 14.7% vs 5.2% on landline. One landline deposit costs 54.5 calls; a mobile one costs 16.3. | `sql/02_funnel_by_channel.sql` |
| 2 | **Stop after the 3rd call.** 88% of all deposits arrive within the first 3 attempts. From the 4th attempt on, each extra attempt converts under 3.3% of the people still being called, and under 1.6% from the 7th. Yet 4th-and-later attempts are 26.5% of all calls made. | `sql/04_contact_fatigue.sql`, chart below |
| 3 | **Past "yes" customers are gold.** People who said yes to a previous campaign convert at **65%** (66.5% if that campaign was in the last week), 7x the 8.8% of people never contacted before. Only 3% of customers called were in this group. | `sql/05_previous_customers.sql` |
| 4 | **Small segments, big lift.** Students (31%, lift 2.8x), retirees (25%, 2.2x) and people over 60 (40%, 3.5x) convert far above average, but together are only 7.3% of customers called. Blue-collar workers are 22% of customers called, at 0.6x lift. | `sql/03_segments.sql` |
| 5 | **The economy moved the needle more than the script.** Across 20 waves of customers in time order, conversion has a correlation of **-0.74** with the 3-month Euribor rate: it rose from about 3% when rates were ~4.9% to 40-52% when rates fell below 1%. | `sql/06_timing_and_macro.sql` |
| 6 | **A 6-rule list, no machine learning, catches two thirds of deposits with 30% of the list.** Calling only the top 30% of customers by a simple points score (past success, mobile, age, job, rate environment, fatigue) reaches 66.7% of all deposits at 25.1% conversion, 2.2x the current rate. | `sql/07_targeting_scorecard.sql` |

![Contact fatigue](charts/contact_fatigue.png)
![Conversion vs Euribor](charts/conversion_vs_euribor.png)
![Lift by job](charts/lift_by_job.png)

## Recommendation for the call center

1. **Cap attempts at 3 per campaign** and move the freed time (26.5% of all calls are 4th-or-later attempts, which bring in 12% of deposits) to new leads.
2. **Call past "yes" customers first,** within a week of a new campaign launch.
3. **Prefer mobile numbers,** and update landline-only customers to mobile when they visit a branch.
4. **Give students and retirees their own script** (savings for study, safe income after retirement) instead of a single generic one.
5. **Plan campaign size around the rate cycle.** When rates fall, deposits sell themselves; when they are high, cut volume and focus on the top segments above.

## Honest limits

- **`duration` (call length) is excluded from targeting.** It is only known after the call ends, so using it would leak the answer.
- **The scorecard was designed on the same data it is scored on,** so the 66.7% is optimistic. The next step would be choosing the rules on the first 70% of customers (time order) and testing on the last 30%.
- **Each row is one customer and the outcome of their last call.** We know how many calls each person got, but not what happened on each earlier call.
- **Rates and conversion moved together, but correlation is not cause.** The bank also made fewer, more selective calls in later periods.
- The "10+" bar in the fatigue chart pools every attempt from the 10th on, so it is not comparable with the single attempts.
- 12 exact duplicate rows were found and kept (they may be genuinely different customers with identical attributes); "unknown" values are kept as their own category (21% for `has_credit_default`).

## How to run

```bash
pip install duckdb pandas matplotlib
python run_all.py          # runs every file in sql/, writes results/*.csv and charts/*.png
```

Every query is plain SQL in `sql/`, numbered in the order a reviewer should read them. Results of the last run are committed in `results/`.

## Data

[Bank Marketing dataset](https://archive.ics.uci.edu/dataset/222/bank+marketing) (bank-additional-full.csv), UCI Machine Learning Repository, licensed CC BY 4.0. S. Moro, P. Cortez and P. Rita (2014), *A Data-Driven Approach to Predict the Success of Bank Telemarketing*, Decision Support Systems 62:22-31. Calls from a Portuguese bank, May 2008 to November 2010.


---
[← Back to the portfolio](../README.md)
