# Applying it to my own app: experiment plan for Locab's unlock price

> Status: **plan, not yet run.** Locab is live on the App Store (since 23 Nov 2026) but does not collect analytics yet; the companion PRD ([product-docs/prd-locab-privacy-first-analytics.md](../../product-docs/prd-locab-privacy-first-analytics.md)) describes the opt-in measurement this test needs. Every number marked *assumption* must be replaced by real data before launch.

## What Locab does

Locab blocks distracting apps during a daily focus block. Opening a blocked app early costs English vocabulary: answer N words to buy 15 minutes. Today the price comes from a fixed table in `Shared/UnlockPricing.swift`:

| Minutes left in the block | 1st unlock | 2nd | 3rd+ |
|---|---|---|---|
| more than 120 | 10 words | 15 | 20 |
| 60-120 | 7 | 10 | 15 |
| under 60 | 5 | 7 | 10 |

The Cookie Cats test showed that **where friction sits changes whether people come back.** Locab has the same tension: a higher price should mean more "urges resisted" (the product's main promise), but if it feels punishing, people uninstall or delete the block.

## Hypothesis

Raising the **first** unlock of the day by 50% (10 → 15, 7 → 10, 5 → 7 words) increases the share of shield views that end in "urge resisted", **without** lowering day-7 retention by more than 1 percentage point.

## Variants

- **A (control):** current table.
- **B (treatment):** first-unlock column raised as above; 2nd and 3rd+ unchanged.
- Assignment: random 50/50 per install, stored in the App Group so the shield extension and the app use the same table.

## Metrics

| Type | Metric | Definition |
|---|---|---|
| Primary | Resist rate | shield views ending in "Never mind" or a quiz left without unlocking ÷ all shield views, per user over 14 days |
| Secondary | Words reviewed per active day | from `StatsHistory.reviewed` |
| Guardrail | Day-7 retention | opened the app or had an active focus block on day 7 after install |
| Guardrail | Block disabled | user turned off the schedule or removed all apps within 14 days |
| Validity | Sample ratio mismatch | chi-square on users per variant, p < 0.01 stops the readout |

## Sample size

Using the same power method as the notebook (two-sided α = 0.05, 80% power):

- *Assumption:* baseline day-7 retention 25%. To detect a 5 pp drop (25% → 20%) needs about **1,100 users per variant**. To detect 3 pp needs about 3,100 per variant.
- At Locab's current, early-stage install volume this would take months, so the realistic plan is: **run it as a guardrail-first test** (stop B early if it is clearly worse on retention), and use the resist rate, which is measured on every shield view and so has far more observations per user, as the main learning.

## Decision rule (agreed before launch)

- Ship B if resist rate improves with p < 0.05 **and** the day-7 retention guardrail does not drop by more than 1 pp (lower bound of the 95% CI above -3 pp).
- Keep A if retention drops, even if resist rate improves: a user who deletes Locab resists nothing.
- If nothing is significant after the planned sample, keep A (simpler) and test a bigger change.
