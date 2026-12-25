# Enterprise Business Intelligence: Project Report
All data is synthetic, so these results show the method and are not market findings.

## Scale
200,000 orders (179,940 completed), 400,612 order lines, 10,000 customers, 200 products, 12 branches, 2023 to 2025.

## KPIs (completed orders, INR)
- Revenue 225.44 crore, gross profit 67.69 crore, margin 30.0%, average order value 12,528.67
- Yearly revenue: 57.11 crore (2023), 78.94 crore (2024, +38.2%), 89.39 crore (2025, +13.2%)

## Insights and recommendations
| Finding | Recommendation |
|---|---|
| Growth slowed from 38.2% to 13.2% | Review customer acquisition and repeat purchases |
| Software has the most revenue but the lowest margin (20%); Electronics earns 40% | Promote higher-margin categories |
| 33.4% of deliveries take over 7 days (average 6.5 days) | Set a delivery target and track it by branch |
| Regions are within a few percent of each other | Compare branches to find local differences |

## Performance
A one-week query on 200,000 orders took about 96 ms with a table scan and about 1.3 ms with the covering index (single run on the test machine; yours will differ). See `outputs/optimization.txt`.

## Predictive insight
Forecast = same month last year x growth rate. Backtest errors for Oct to Dec 2025 were 3.1%, 0.2% and 1.9% (mean 1.7%). Forecast for Jan to Mar 2026: 7.63, 6.86 and 7.55 crore. The generated data is smooth, so accuracy on real data would likely be lower.

## Testing
Run on MySQL 8.0 (Linux). The status audit and stock triggers were tested, including rejection of an oversized sale. The scheduled event was created but not observed firing. Power BI/Tableau connection was not tested.
