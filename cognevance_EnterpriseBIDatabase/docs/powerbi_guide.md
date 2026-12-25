# Connect to Power BI Desktop
This repository has no .pbix file; build it with these steps.
1. Get data > Text/CSV, and load the files in `data/bi_exports/`. (For a live connection use Get data > MySQL database, server `localhost`, database `cognevance_enterprise`; Power BI may ask you to install the MySQL connector.)
2. Line chart: `monthly_kpi` month_start and revenue.
3. Column charts: region_sales and category_sales by revenue. Donut: segment_sales.
4. Cards: sum of revenue, profit and orders from monthly_kpi.
5. Save as `dashboard/enterprise.pbix` and put a screenshot in `screenshots/`.
