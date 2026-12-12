<p align="center"><img src="assets/cover.png" alt="Analytics & Product Portfolio by Chusen Kamaludin" width="100%"></p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL-DuckDB%20%7C%20PostgreSQL-2E4BF0" alt="SQL">
  <img src="https://img.shields.io/badge/Python-pandas%20%7C%20SciPy%20%7C%20statsmodels-2E4BF0" alt="Python">
  <img src="https://img.shields.io/badge/Focus-Fintech%20%7C%20Product%20%7C%20Green%20finance-1F9D55" alt="Focus">
  <img src="https://img.shields.io/badge/Data-100%25%20public-9AA3B2" alt="Public data">
</p>

I build iOS apps at Apple Developer Academy @UC (three are on the App Store), hold a degree in Islamic Economics from Universitas Airlangga, sold banking products at BNI and interned at a Sharia fintech (ALAMI). I'm currently taking the Google Data Analytics course (started December 2026).

This repo shows how I work: **start from a business decision, get the data, test it honestly, and end with a recommendation someone can act on.**

---

## Projects

### 🏦 [Which customers should a bank call?](bank-telemarketing-sql-analysis) · SQL
<img src="bank-telemarketing-sql-analysis/charts/contact_fatigue.png" align="right" width="38%" alt="Contact fatigue chart">

41,188 customers and 105,754 calls from a bank's deposit campaign, analysed in 8 SQL files (CTEs, window functions, `NTILE`, `PERCENT_RANK`, `CORR`).

- **88%** of deposits come in the first 3 calls, yet 4th-and-later attempts are 26.5% of all calls
- Past "yes" customers convert at **65%**, 7x everyone else
- A 6-rule scorecard reaches **67% of deposits with 30% of the calls**

<br clear="right"/>

### 🧪 [Does moving a gate hurt retention?](mobile-ab-test-retention) · A/B testing
<img src="mobile-ab-test-retention/charts/bootstrap_retention.png" align="right" width="38%" alt="Bootstrap chart">

A full experiment readout on 90,188 mobile-game players: SRM check, z-test, bootstrap, Mann-Whitney, power analysis.

- Day-7 retention **-0.82 pp** (p = 0.002) when the gate moves from level 30 to 40 → **don't ship**
- Diagnosed *where* the loss happens (players with 40-99 rounds)
- Applied the method to **my own App Store app, Locab**: an experiment plan built on its real price table

<br clear="right"/>

### 🌱 [Can Indonesia hit its 2030 clean-power target?](indonesia-energy-transition-analysis) · Green finance
<img src="indonesia-energy-transition-analysis/charts/renewables_gap_2030.png" align="right" width="38%" alt="Renewables gap chart">

Kaya/LMDI decomposition, ASEAN benchmarking and scenarios against the JETP target of 44% renewable power by 2030.

- Coal went from **39% → 61%** of electricity (2010-2024)
- Renewables must grow **~22% a year** vs 6.5% historically
- Gap of about **120 TWh** in 2030 if the past trend continues

<br clear="right"/>

### 📄 [Product requirement docs](product-docs) · Product management

| PRD | What it shows |
|---|---|
| [Privacy-first analytics for Locab](product-docs/prd-locab-privacy-first-analytics.md) | Measurement for a live app that promises privacy; requirements mapped to real Swift code |
| [Kantong Hijau: a green savings pocket](product-docs/prd-green-savings-pocket.md) | Fintech feature linking round-up savings with green retail sukuk; metrics, experiments, greenwashing and regulatory risks |

---

## How I approach an analysis

1. **Decision first.** Every project opens with the decision it informs, not the dataset.
2. **Metrics before results.** Primary, secondary and guardrail metrics are written down before looking.
3. **Check the data.** Duplicates, placeholder values, bots, sample ratio mismatch, data breaks.
4. **Say what it can't prove.** Each README has an *Honest limits* section.
5. **End with an action.** A recommendation, a ship / don't-ship call, or a PRD.

## Run it yourself

```bash
git clone https://github.com/chusenkamal/analytics-portfolio.git
cd analytics-portfolio
pip install -r requirements.txt

python bank-telemarketing-sql-analysis/run_all.py      # SQL project
jupyter notebook                                        # open the two notebooks
```

## Repo map

```
analytics-portfolio/
├── bank-telemarketing-sql-analysis/   sql/ (8 queries) · run_all.py · results/ · charts/
├── mobile-ab-test-retention/          ab_test_readout.ipynb · docs/locab-experiment-plan.md
├── indonesia-energy-transition-analysis/   energy_transition.ipynb · data/ (OWID subset)
├── product-docs/                      two PRDs
└── requirements.txt
```

## About me

**Apps I built:** [Coudle](https://apps.apple.com/id/app/coudle-couples-drawing-app/id6832904619) (couples drawing app), CineLog (movie diary), Locab (vocabulary-priced app blocker).
**Looking for:** Data Analyst, Business Analyst and Associate Product Manager roles, especially in fintech and banking. Also preparing for a master's in Business Analytics / Green Finance.

[Portfolio site](https://chusenkamal.github.io) · [LinkedIn](https://linkedin.com/in/chsnkamal)

<sub>All datasets are public and credited in each project. Analysis and writing by Chusen Kamaludin.</sub>
