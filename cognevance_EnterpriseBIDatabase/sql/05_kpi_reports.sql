USE cognevance_enterprise;
-- K1 Headline KPIs
SELECT COUNT(DISTINCT order_id) orders, SUM(revenue) revenue, SUM(profit) profit, ROUND(SUM(profit)*100/SUM(revenue),1) margin_pct,
  ROUND(SUM(revenue)/COUNT(DISTINCT order_id),2) avg_order_value FROM vw_sales;
-- K2 Yearly sales
SELECT YEAR(month_start) yr, SUM(orders) orders, SUM(revenue) revenue, SUM(profit) profit FROM monthly_kpi GROUP BY yr ORDER BY yr;
-- K3 Sales by region
SELECT region_name, SUM(revenue) revenue, SUM(profit) profit FROM vw_sales GROUP BY region_name ORDER BY revenue DESC;
-- K4 Sales by category
SELECT category_name, SUM(revenue) revenue, ROUND(SUM(profit)*100/SUM(revenue),1) margin_pct FROM vw_sales GROUP BY category_name ORDER BY revenue DESC;
-- K5 Customer segments
SELECT segment, COUNT(DISTINCT customer_id) customers, SUM(revenue) revenue FROM vw_sales GROUP BY segment ORDER BY revenue DESC;
-- K6 Operations: delivery time and order status
SELECT ROUND(AVG(DATEDIFF(s.delivered_date,o.order_date)),2) avg_delivery_days,
  ROUND(SUM(DATEDIFF(s.delivered_date,o.order_date)>7)*100/COUNT(*),1) over_7_days_pct FROM shipments s JOIN orders o USING(order_id);
SELECT status, COUNT(*) orders FROM orders GROUP BY status ORDER BY orders DESC;
