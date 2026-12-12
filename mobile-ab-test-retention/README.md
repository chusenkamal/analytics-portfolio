# Does moving a gate hurt retention? A/B test readout (90,188 players)

![Python](https://img.shields.io/badge/Python-SciPy%20%7C%20statsmodels-2E4BF0) ![Method](https://img.shields.io/badge/Method-A%2FB%20testing-1F9D55) ![Players](https://img.shields.io/badge/Players-90%2C188-9AA3B2)

A full experiment readout on a real mobile-game A/B test, written the way a product analyst would present it to a PM, followed by an experiment plan for my own App Store app, **Locab**.

**Tools:** Python (pandas, SciPy, statsmodels), Jupyter.
**Skills shown:** experiment design (primary / secondary / guardrail metrics), sample ratio mismatch check, two-proportion z-test with confidence intervals, bootstrap, Mann-Whitney for skewed data, power analysis, segment diagnosis, a clear ship / don't-ship decision.

## The test

In the puzzle game *Cookie Cats*, players hit a gate that forces a wait (or a purchase). The team moved the first gate from **level 30 → level 40** for half of 90,189 new players.

## Result

| Metric | gate_30 (control) | gate_40 | Difference | 95% CI | p |
|---|---|---|---|---|---|
| **7-day retention (primary)** | 19.02% | 18.20% | **-0.82 pp** (-4.3% relative) | -1.33 to -0.31 pp | 0.002 |
| 1-day retention | 44.82% | 44.23% | -0.59 pp | -1.24 to +0.06 pp | 0.074 |
| Rounds played (median) | 17 | 16 | not significant (Mann-Whitney p = 0.051) | | |

**Decision: keep the gate at level 30.** In 99.9% of bootstrap resamples the control group retains better at day 7.

![Bootstrap](charts/bootstrap_retention.png)

**Why it happens:** the groups look the same for players who quit early and for heavy players. The gap is in players with 40-99 rounds (e.g. 41.0% vs 36.0% day-7 retention at 60-99 rounds), the players who got an early break in control but not in treatment.

![Retention by band](charts/retention_by_band.png)

**Caveats raised in the readout:** a small but significant sample ratio mismatch (49.6% / 50.4%, p = 0.009) that engineering should check; one bot-like player (49,854 rounds in 14 days) removed; revenue at the gate is not in the data, so it should be checked before final sign-off.

## From analysis to my own product

[`docs/locab-experiment-plan.md`](docs/locab-experiment-plan.md) applies the same method to Locab, my iOS app that makes you answer English vocabulary to unlock distracting apps: hypothesis, variants based on the real price table in the code, metrics, sample size and a pre-agreed decision rule.

## How to run

```bash
pip install pandas numpy scipy statsmodels matplotlib jupyter
jupyter notebook ab_test_readout.ipynb
```

## Data

Cookie Cats A/B test data (90,189 players, 14-day window), originally published by Tactile Entertainment through DataCamp's public project; copy from a public GitHub mirror. Used here for learning and portfolio purposes.


---
[← Back to the portfolio](../README.md)
