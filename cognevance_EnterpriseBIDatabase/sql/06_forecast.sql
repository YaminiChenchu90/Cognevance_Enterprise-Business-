USE cognevance_enterprise;
-- Forecast = same month a year earlier x growth rate. This is a simple estimate, not machine learning.
-- F1 Backtest: predict Oct-Dec 2025 using only data up to Sep 2025.
WITH g AS (SELECT SUM(IF(YEAR(month_start)=2025,revenue,0))/SUM(IF(YEAR(month_start)=2024,revenue,0)) f
           FROM monthly_kpi WHERE MONTH(month_start)<=9 AND YEAR(month_start) IN (2024,2025))
SELECT a.month_start, a.revenue actual, ROUND(p.revenue*g.f,2) predicted,
  ROUND(ABS(a.revenue-p.revenue*g.f)*100/a.revenue,1) error_pct
FROM monthly_kpi a JOIN monthly_kpi p ON p.month_start=DATE_SUB(a.month_start, INTERVAL 1 YEAR) CROSS JOIN g
WHERE a.month_start>='2025-10-01' ORDER BY a.month_start;
-- F2 Forecast for Jan-Mar 2026.
WITH g AS (SELECT SUM(IF(YEAR(month_start)=2025,revenue,0))/SUM(IF(YEAR(month_start)=2024,revenue,0)) f FROM monthly_kpi)
SELECT DATE_ADD(month_start, INTERVAL 1 YEAR) forecast_month, ROUND(revenue*g.f,2) predicted_revenue
FROM monthly_kpi CROSS JOIN g WHERE month_start BETWEEN '2025-01-01' AND '2025-03-01' ORDER BY forecast_month;
