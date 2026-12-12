"""Run every query in sql/ against DuckDB, save each result to results/, and draw the charts.

    pip install duckdb pandas matplotlib
    python run_all.py
"""
import os
from pathlib import Path

import duckdb
import matplotlib.pyplot as plt

ROOT = Path(__file__).parent
os.chdir(ROOT)  # the SQL reads data/ with a relative path
con = duckdb.connect()

def statements(path):
    """Split a .sql file into statements with DuckDB's own parser (safe with ';' inside strings)."""
    return [st.query for st in con.extract_statements(path.read_text())]

results = {}
for sql_file in sorted((ROOT / "sql").glob("*.sql")):
    for i, stmt in enumerate(statements(sql_file), start=1):
        rel = con.sql(stmt)
        if rel is None or sql_file.stem.startswith("00"):   # 00_setup only builds the table
            continue
        df = rel.df()
        name = f"{sql_file.stem}_{i}"
        results[name] = df
        df.to_csv(ROOT / "results" / f"{name}.csv", index=False)
        print(f"\n=== {name} ===\n{df.to_string(index=False)}")

# ---- charts -------------------------------------------------------------
plt.rcParams.update({"figure.dpi": 150, "axes.spines.top": False, "axes.spines.right": False,
                     "font.size": 10})
BLUE, GREY = "#2E4BF0", "#9AA3B2"

fat = results["04_contact_fatigue_1"]
fig, ax = plt.subplots(figsize=(7, 3.6))
ax.bar(fat["attempt"].astype(str).replace({"10": "10+"}), fat["marginal_conversion_pct"],
       color=[BLUE if a <= 3 else GREY for a in fat["attempt"]])
ax.set_xlabel("Call attempt in the same campaign")
ax.set_ylabel("Conversion at this attempt (%)")
ax.set_title("Calls after the 3rd attempt rarely convert")
fig.tight_layout(); fig.savefig(ROOT / "charts" / "contact_fatigue.png")

mac = results["06_timing_and_macro_1"]
fig, ax1 = plt.subplots(figsize=(7, 3.6))
ax1.plot(mac["wave"], mac["conversion_pct"], color=BLUE, marker="o", label="Conversion %")
ax1.set_xlabel("Wave (time order, ~2,060 customers each)")
ax1.set_ylabel("Conversion (%)", color=BLUE)
ax2 = ax1.twinx()
ax2.plot(mac["wave"], mac["avg_euribor_3m"], color=GREY, linestyle="--", label="Euribor 3m")
ax2.set_ylabel("3-month Euribor (%)", color=GREY)
ax2.spines["top"].set_visible(False)
ax1.set_title("Conversion jumped when interest rates fell")
fig.tight_layout(); fig.savefig(ROOT / "charts" / "conversion_vs_euribor.png")

seg = results["03_segments_1"]
job = seg[seg["dimension"] == "job"].sort_values("lift")
fig, ax = plt.subplots(figsize=(7, 3.8))
ax.barh(job["segment"], job["lift"], color=[BLUE if l > 1 else GREY for l in job["lift"]])
ax.axvline(1, color="black", linewidth=0.8)
ax.set_xlabel("Lift vs. average conversion (1.0 = average)")
ax.set_title("Students and retirees convert 2-3x the average")
fig.tight_layout(); fig.savefig(ROOT / "charts" / "lift_by_job.png")
print("\nCharts saved to charts/")
