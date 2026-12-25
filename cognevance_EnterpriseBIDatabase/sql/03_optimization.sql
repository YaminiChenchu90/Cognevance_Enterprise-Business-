-- Same query before and after indexing. EXPLAIN ANALYZE runs it and reports actual time.
USE cognevance_enterprise;
EXPLAIN ANALYZE SELECT status, COUNT(*) FROM orders WHERE order_date BETWEEN '2025-12-01' AND '2025-12-07' GROUP BY status;
CREATE INDEX idx_orders_date_status ON orders (order_date, status);
ANALYZE TABLE orders;
EXPLAIN ANALYZE SELECT status, COUNT(*) FROM orders WHERE order_date BETWEEN '2025-12-01' AND '2025-12-07' GROUP BY status;
