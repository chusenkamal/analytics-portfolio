# Can Indonesia hit its 2030 clean-power target? An energy-transition data check

![Python](https://img.shields.io/badge/Python-pandas%20%7C%20matplotlib-2E4BF0) ![Theme](https://img.shields.io/badge/Theme-Green%20finance%20%7C%20ESG-1F9D55) ![Data](https://img.shields.io/badge/Data-Our%20World%20in%20Data-9AA3B2)

Indonesia's JETP investment plan (CIPP, November 2023) targets **44% renewable electricity by 2030** and a **250 MtCO2** cap for on-grid power. This project uses open data to ask where Indonesia stands, what drives its emissions, and how large the gap is that green finance has to fill.

**Tools:** Python (pandas, NumPy, matplotlib), Jupyter.
**Skills shown:** Kaya / LMDI decomposition, peer benchmarking, scenario analysis, spotting a data break, translating a macro gap into a finance question.

## Key findings

| | |
|---|---|
| Fossil CO2, 2000 → 2025 | 283 → 822 Mt (4.4% a year). Still only 2.9 t per person, below the world average of 4.7 t |
| What drove it (2000-2021) | Rising income per person (+358 Mt) and population (+108 Mt). Energy efficiency offset -190 Mt. The carbon content of energy **rose** (+74 Mt): growth ran on coal |
| Coal in the power mix | 39% in 2010 → 61% in 2024 |
| Renewables in the power mix, 2024 | 18.1% (Vietnam: 45%) vs a 44% target |
| What 2030 needs | about 218 TWh of renewable power vs 67 TWh in 2024: about **22% growth a year**, vs 6.5% a year over 2017-2024 |
| Gap if past growth continues | about **120 TWh** of renewable output short in 2030 |

![Renewables gap](charts/renewables_gap_2030.png)
![Kaya decomposition](charts/kaya_decomposition.png)
![Power mix](charts/power_mix.png)
![CO2 vs ASEAN peers](charts/co2_index_asean.png)

## Why it matters for finance

- The gap is a pipeline of projects (solar, geothermal, hydro, grid, storage). The US$20bn JETP package is the anchor, not the whole bill.
- OJK's sustainable finance taxonomy (TKBI, launched February 2024, version 2 in February 2025) decides which of these loans banks can classify as green or transition.
- Next step I want to build: a bank-level view (share of loans in coal-exposed sectors vs green sectors) linked with company-level data, extending my undergraduate thesis on governance and environmental disclosure of Indonesian listed companies (Bloomberg panel data).

## Honest limits

- OWID covers **all** electricity; the CIPP target covers the on-grid system and excludes captive coal plants at industrial parks, so 44% is not an exact like-for-like comparison.
- The dataset's primary energy for Indonesia jumps 25% in 2022 while GDP grew about 5%, which looks like a statistical revision, so the long decomposition stops at 2021.
- Demand growth scenarios (3%, recent trend 4.9%, 6%) are my assumptions.

## How to run

```bash
pip install pandas numpy matplotlib jupyter
jupyter notebook energy_transition.ipynb
```

## Sources

- Our World in Data, [CO2 and greenhouse gas emissions](https://github.com/owid/co2-data) and [Energy](https://github.com/owid/energy-data) datasets (CC BY 4.0). Filtered copies for Indonesia and peers are in `data/`.
- JETP CIPP targets: [Enerdata, 6 Nov 2023](https://www.enerdata.net/publications/daily-energy-news/indonesia-unveils-new-plan-more-ambitious-emission-and-renewable-targets.html); [BMZ JETP Indonesia factsheet](https://bmz.de/resource/blob/248482/factsheet-jetp-indonesia-en.pdf).
- TKBI: [OJK press conference, 20 Feb 2024](https://keuanganberkelanjutan.ojk.go.id/keuanganberkelanjutan/en/newsmedia/detailpressconference/3373/indonesian-taxonomy-for-sustainable-finance); [OJK, TKBI version 2](https://ojk.go.id/id/berita-dan-kegiatan/siaran-pers/Pages/Taksonomi-untuk-Keuangan-Berkelanjutan-Indonesia-TKBI-Versi-2.aspx).


---
[← Back to the portfolio](../README.md)
