"""Exports summary CSVs for Power BI/Tableau and draws the dashboard image.
Usage: python3 scripts/export_and_dashboard.py [mysql options such as -u root -pPASSWORD]"""
import subprocess, sys, csv
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
def export(name, sql):
    out = subprocess.run(["mysql","-B",*sys.argv[1:],"cognevance_enterprise","-e",sql],capture_output=True,text=True,check=True).stdout
    rows = [l.split("\t") for l in out.splitlines()]
    csv.writer(open(f"data/bi_exports/{name}.csv","w",newline="")).writerows(rows)
    return rows[1:]
m = export("monthly_kpi","SELECT * FROM monthly_kpi ORDER BY month_start")
r = export("region_sales","SELECT region_name, SUM(revenue) revenue, SUM(profit) profit FROM vw_sales GROUP BY 1")
c = export("category_sales","SELECT category_name, SUM(revenue) revenue, SUM(profit) profit FROM vw_sales GROUP BY 1")
s = export("segment_sales","SELECT segment, SUM(revenue) revenue FROM vw_sales GROUP BY 1")
fig, ax = plt.subplots(2,2,figsize=(14,8))
ax[0,0].plot([x[0][:7] for x in m],[float(x[2])/1e7 for x in m]); ax[0,0].set_xticks(range(0,len(m),6)); ax[0,0].set_title("Monthly revenue (INR crore)")
for a,d,t in [(ax[0,1],r,"Region"),(ax[1,0],c,"Category"),(ax[1,1],s,"Segment")]:
    a.bar([x[0] for x in d],[float(x[1])/1e7 for x in d]); a.set_title(f"Revenue by {t.lower()} (INR crore)"); a.tick_params(axis="x",labelrotation=15)
fig.suptitle("Enterprise sales dashboard (synthetic data)"); fig.tight_layout(); fig.savefig("dashboard/dashboard.png",dpi=120)
