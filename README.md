
# Enterprise Business Intelligence Database (SQL)
Cognevance Technologies, Data Analysis with SQL, Level 3. **Synthetic data.**

<img width="1680" height="960" alt="image" src="https://github.com/user-attachments/assets/a8d716e9-e247-4cb9-8cdc-32c8d1ea7550" />


A normalised MySQL database with 200,000 orders, index optimisation, triggers, a stored procedure, a scheduled event, KPI reports and a simple revenue forecast.

## Structure
- `sql/`: schema, data generator, optimisation, views/triggers/procedure, KPI reports, forecast
- `data/bi_exports/`: CSV files for Power BI or Tableau
- `dashboard/`: dashboard image
- `docs/`: architecture and Power BI guide
- `reports/`: project report
- `outputs/`: query results
- `screenshots/`, `scripts/`

## Run (MySQL 8.0+ Command Line Client)
Run `01` to `06` once, in order. `01` deletes and rebuilds `cognevance_enterprise`.
```sql
source C:/cognevance_EnterpriseBIDatabase/sql/01_schema.sql
source C:/cognevance_EnterpriseBIDatabase/sql/02_load_data.sql
source C:/cognevance_EnterpriseBIDatabase/sql/03_optimization.sql
source C:/cognevance_EnterpriseBIDatabase/sql/04_views_triggers_procedures.sql
source C:/cognevance_EnterpriseBIDatabase/sql/05_kpi_reports.sql
source C:/cognevance_EnterpriseBIDatabase/sql/06_forecast.sql
