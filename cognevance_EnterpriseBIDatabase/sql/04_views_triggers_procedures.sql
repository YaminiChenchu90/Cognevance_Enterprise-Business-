USE cognevance_enterprise;
CREATE OR REPLACE VIEW vw_sales AS
SELECT o.order_id, o.order_date, o.customer_id, c.segment, r.region_name, b.branch_name, cat.category_name, p.product_name,
  i.quantity, i.quantity*i.price AS revenue, i.quantity*(i.price-p.cost) AS profit
FROM orders o JOIN order_items i ON i.order_id=o.order_id JOIN products p ON p.product_id=i.product_id
JOIN categories cat ON cat.category_id=p.category_id JOIN customers c ON c.customer_id=o.customer_id
JOIN employees e ON e.employee_id=o.employee_id JOIN branches b ON b.branch_id=e.branch_id
JOIN regions r ON r.region_id=b.region_id WHERE o.status='Completed';

DELIMITER $$
-- Trigger: block a sale that exceeds stock, otherwise reduce stock.
CREATE TRIGGER trg_item_stock BEFORE INSERT ON order_items FOR EACH ROW
BEGIN
  IF (SELECT stock FROM products WHERE product_id=NEW.product_id FOR UPDATE) < NEW.quantity THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient stock';
  END IF;
  UPDATE products SET stock = stock - NEW.quantity WHERE product_id=NEW.product_id;
END$$
-- Trigger: keep a history of order status changes.
CREATE TRIGGER trg_order_audit AFTER UPDATE ON orders FOR EACH ROW
BEGIN
  IF OLD.status <> NEW.status THEN
    INSERT INTO order_audit (order_id, old_status, new_status) VALUES (NEW.order_id, OLD.status, NEW.status);
  END IF;
END$$
-- Procedure: rebuild the monthly KPI table (the automated report).
CREATE PROCEDURE sp_refresh_kpi()
BEGIN
  REPLACE INTO monthly_kpi
  SELECT DATE_SUB(order_date, INTERVAL DAYOFMONTH(order_date)-1 DAY) m, COUNT(DISTINCT order_id), SUM(revenue), SUM(profit)
  FROM vw_sales GROUP BY m;
END$$
DELIMITER ;
CALL sp_refresh_kpi();
-- Event: refresh automatically every month while the MySQL server is running.
CREATE EVENT ev_monthly_kpi ON SCHEDULE EVERY 1 MONTH STARTS '2027-01-01 01:00:00' DO CALL sp_refresh_kpi();
