

-- 1) Drop if exists (safe rerun)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- 2) Create tables
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  product_name TEXT NOT NULL,
  category TEXT,
  price NUMERIC(10,2) NOT NULL,
  in_stock INT NOT NULL DEFAULT 0
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  order_date DATE NOT NULL,
  status TEXT NOT NULL, -- e.g., 'placed','shipped','delivered','cancelled'
  shipping_address TEXT
);

CREATE TABLE order_items (
  order_item_id SERIAL PRIMARY KEY,
  order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
  product_id INT NOT NULL REFERENCES products(product_id),
  quantity INT NOT NULL,
  unit_price NUMERIC(10,2) NOT NULL
);

-- 3) Insert sample customers
INSERT INTO customers (first_name, last_name, email, created_at) VALUES
('Alice','Nguyen','alice@example.com','2025-01-02'),
('Bob','Smith','bob@example.com','2025-02-15'),
('Carlos','Diaz','carlos@example.com','2025-03-10'),
('Dana','Khan','dana@example.com','2025-04-05'),
('Eve','Johnson','eve@example.com','2025-05-20');

-- 4) Insert sample products
INSERT INTO products (product_name, category, price, in_stock) VALUES
('USB-C Charger','Accessories',19.99,120),
('Wireless Mouse','Accessories',29.99,75),
('Mechanical Keyboard','Accessories',89.99,30),
('27" Monitor','Electronics',249.99,15),
('Laptop Stand','Accessories',39.99,200),
('Noise-Cancelling Headphones','Electronics',149.99,40);

-- 5) Insert sample orders
INSERT INTO orders (customer_id, order_date, status, shipping_address) VALUES
(1,'2025-06-01','delivered','123 Maple St, City A'),
(2,'2025-06-03','delivered','456 Oak Ave, City B'),
(1,'2025-06-10','shipped','123 Maple St, City A'),
(3,'2025-06-11','placed','789 Pine Rd, City C'),
(4,'2025-06-12','cancelled','321 Elm St, City D'),
(5,'2025-06-15','delivered','222 Birch Ln, City E'),
(2,'2025-06-20','placed','456 Oak Ave, City B');

-- 6) Insert sample order_items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 19.99),  -- Alice buys 2 chargers
(1, 2, 1, 29.99),  -- Alice buys 1 mouse
(2, 4, 1, 249.99), -- Bob buys a monitor
(3, 3, 1, 89.99),  -- Alice (later) buys keyboard
(3, 5, 1, 39.99),
(4, 6, 2, 149.99), -- Carlos orders 2 headphones
(5, 2, 1, 29.99),  -- Dana cancelled order had 1 mouse
(6, 5, 3, 39.99),  -- Eve buys 3 laptop stands
(6, 1, 1, 19.99),
(7, 2, 2, 29.99),  -- Bob placed order with 2 mice
(7, 1, 1, 19.99);

-- 7) Helpful derived column: order total view (optional)
CREATE OR REPLACE VIEW order_totals AS
SELECT
  o.order_id,
  o.customer_id,
  o.order_date,
  o.status,
  SUM(oi.quantity * oi.unit_price) AS total_amount
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.customer_id, o.order_date, o.status;

-- Viewing your tables

-- Show all customers
SELECT * FROM customers ORDER BY customer_id;

-- Show products under $50
SELECT product_id, product_name, price FROM products WHERE price < 50 ORDER BY price;

-- Join orders with customer name and total (using view)
SELECT o.order_id, c.first_name || ' ' || c.last_name AS customer,
       o.order_date, o.status, ot.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_totals ot ON o.order_id = ot.order_id
ORDER BY o.order_date DESC;


-- Aggregation (Sales by Product)
SELECT p.product_name,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;



-- Customer Lifetime Spend Ranking
SELECT customer_id, full_name, total_spend,
       RANK() OVER (ORDER BY total_spend DESC) AS spend_rank
FROM (
  SELECT c.customer_id, c.first_name || ' ' || c.last_name AS full_name,
         COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_spend
  FROM customers c
  LEFT JOIN orders o ON c.customer_id = o.customer_id
  LEFT JOIN order_items oi ON o.order_id = oi.order_id
  GROUP BY c.customer_id, c.first_name, c.last_name
) t;



-- Monthly Revenue CTE

WITH monthly AS (
  SELECT date_trunc('month', o.order_date)::date AS month,
         SUM(oi.quantity * oi.unit_price) AS revenue
  FROM orders o
  JOIN order_items oi ON o.order_id = oi.order_id
  GROUP BY 1
)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue,
       CASE WHEN LAG(revenue) OVER (ORDER BY month) IS NULL THEN NULL
            ELSE ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month), 2)
       END AS pct_change
FROM monthly
ORDER BY month;







