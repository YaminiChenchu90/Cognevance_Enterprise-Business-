DROP DATABASE IF EXISTS cognevance_enterprise;
CREATE DATABASE cognevance_enterprise;
USE cognevance_enterprise;
CREATE TABLE regions (region_id INT PRIMARY KEY, region_name VARCHAR(20) NOT NULL UNIQUE);
CREATE TABLE branches (branch_id INT PRIMARY KEY, branch_name VARCHAR(40) NOT NULL, region_id INT NOT NULL,
  FOREIGN KEY (region_id) REFERENCES regions(region_id));
CREATE TABLE employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(40) NOT NULL, branch_id INT NOT NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(branch_id));
CREATE TABLE categories (category_id INT PRIMARY KEY, category_name VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE suppliers (supplier_id INT PRIMARY KEY, supplier_name VARCHAR(40) NOT NULL);
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(40) NOT NULL, category_id INT NOT NULL, supplier_id INT NOT NULL,
  price DECIMAL(10,2) NOT NULL, cost DECIMAL(10,2) NOT NULL, stock INT NOT NULL CHECK (stock >= 0),
  FOREIGN KEY (category_id) REFERENCES categories(category_id), FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id));
CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(40) NOT NULL,
  segment ENUM('Retail','Corporate','Small Business') NOT NULL);
CREATE TABLE orders (order_id INT AUTO_INCREMENT PRIMARY KEY, customer_id INT NOT NULL, employee_id INT NOT NULL,
  order_date DATE NOT NULL, status ENUM('Completed','Cancelled','Returned','Pending') NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id), FOREIGN KEY (employee_id) REFERENCES employees(employee_id));
CREATE TABLE order_items (order_id INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL CHECK (quantity > 0),
  price DECIMAL(10,2) NOT NULL, PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));
CREATE TABLE shipments (order_id INT PRIMARY KEY, shipped_date DATE NOT NULL, delivered_date DATE NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id));
CREATE TABLE order_audit (audit_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL,
  old_status VARCHAR(20), new_status VARCHAR(20), changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE monthly_kpi (month_start DATE PRIMARY KEY, orders INT, revenue DECIMAL(16,2), profit DECIMAL(16,2));
