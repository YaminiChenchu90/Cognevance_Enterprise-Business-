# Architecture and workflow
```mermaid
erDiagram
    regions ||--o{ branches : has
    branches ||--o{ employees : employs
    employees ||--o{ orders : handles
    customers ||--o{ orders : places
    orders ||--|{ order_items : contains
    products ||--o{ order_items : sold
    categories ||--o{ products : groups
    suppliers ||--o{ products : supplies
    orders ||--o| shipments : ships
```
**Flow:** load data → index → views and triggers → `sp_refresh_kpi` fills `monthly_kpi` (also scheduled monthly by `ev_monthly_kpi`) → reports, CSV exports, dashboard.

**Design:** normalised to 3NF. `monthly_kpi` is a deliberate summary table for fast reporting. `order_audit` records status changes. The stock trigger applies to sales entered after setup, not to the loaded history, and cancelling an order does not restock it.
