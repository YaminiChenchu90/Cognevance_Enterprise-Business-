-- Generates the synthetic dataset inside MySQL: 200,000 orders. CRC32 gives the same "random" values on every run.
USE cognevance_enterprise;
SET SESSION cte_max_recursion_depth = 200000;
CREATE TABLE seq (n INT PRIMARY KEY);
INSERT INTO seq WITH RECURSIVE s AS (SELECT 1 n UNION ALL SELECT n+1 FROM s WHERE n < 200000) SELECT n FROM s;
INSERT INTO regions VALUES (1,'North'),(2,'South'),(3,'East'),(4,'West');
INSERT INTO branches SELECT n, CONCAT('Branch ',n), 1 + MOD(n,4) FROM seq WHERE n <= 12;
INSERT INTO employees SELECT n, CONCAT('Employee ',n), 1 + MOD(n,12) FROM seq WHERE n <= 120;
INSERT INTO categories VALUES (1,'Electronics'),(2,'Furniture'),(3,'Office Supplies'),(4,'Networking'),(5,'Software');
INSERT INTO suppliers SELECT n, CONCAT('Supplier ',n) FROM seq WHERE n <= 20;
INSERT INTO products SELECT n, CONCAT('Product ',n), 1+MOD(n,5), 1+MOD(n,20),
  200 + MOD(CRC32(CONCAT('p',n)),4800), ROUND((200 + MOD(CRC32(CONCAT('p',n)),4800)) * (0.60 + MOD(n,5)*0.05),2), 1000000
  FROM seq WHERE n <= 200;
INSERT INTO customers SELECT n, CONCAT('Customer ',n), ELT(1+MOD(CRC32(CONCAT('s',n)),3),'Retail','Corporate','Small Business')
  FROM seq WHERE n <= 10000;
-- Later dates are more likely (growth); 8% of orders move to October/November (festive peak).
INSERT INTO orders (order_id, customer_id, employee_id, order_date, status)
SELECT n, 1+MOD(CRC32(CONCAT('c',n)),10000), 1+MOD(CRC32(CONCAT('e',n)),120),
  IF(MOD(CRC32(CONCAT('f',n)),100) < 8,
     DATE_ADD(MAKEDATE(YEAR(d),274), INTERVAL MOD(CRC32(CONCAT('g',n)),61) DAY), d),
  CASE WHEN MOD(CRC32(CONCAT('t',n)),100) < 90 THEN 'Completed' WHEN MOD(CRC32(CONCAT('t',n)),100) < 95 THEN 'Cancelled'
       WHEN MOD(CRC32(CONCAT('t',n)),100) < 99 THEN 'Returned' ELSE 'Pending' END
FROM (SELECT n, DATE_ADD('2023-01-01', INTERVAL FLOOR(POW(MOD(CRC32(CONCAT('d',n)),100000)/100000, 0.8)*1096) DAY) d FROM seq) x;
INSERT INTO order_items
SELECT s.n, p.product_id, 1+MOD(CRC32(CONCAT('q',s.n,k.k)),4), p.price
FROM seq s JOIN (SELECT 0 k UNION ALL SELECT 1 UNION ALL SELECT 2) k ON k.k <= MOD(CRC32(CONCAT('k',s.n)),3)
JOIN products p ON p.product_id = 1 + MOD(MOD(CRC32(CONCAT('i',s.n)),200) + k.k*67, 200);
INSERT INTO shipments
SELECT order_id, DATE_ADD(order_date, INTERVAL 1+MOD(order_id,3) DAY),
  DATE_ADD(order_date, INTERVAL 3+MOD(order_id,3)+MOD(CRC32(order_id),6) DAY)
FROM orders WHERE status IN ('Completed','Returned');
DROP TABLE seq;
