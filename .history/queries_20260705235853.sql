-- ==================================================
-- View Customers
-- ==================================================
SELECT * FROM Customers;

-- ===================================================
-- View Menu Items
-- ===================================================
SELECT * FROM menu_items;

-- ==================================================
-- Show Only Desserts
-- =================================================
SELECT * FROM menu_items
WHERE Category = 'Dessert';

-- ==================================================
-- Menu Sorted by PRICE
-- ==================================================
SELECT * FROM menu_items
ORDER BY Price ASC;

-- ==================================================
-- Find Menu Cheaper Than $10
-- ==================================================
SELECT items_name, price FROM menu_items
WHERE Price < 10.00;

-- ==================================================
-- Count Menu Items in Each Category
-- ==================================================
SELECT Category, COUNT(*) AS ItemCount FROM menu_items
GROUP BY Category
ORDER BY Category ASC;

-- ==================================================
-- Count Employees by Position
-- ==================================================
SELECT Position, COUNT(*) AS EmployeeCount FROM Employees
GROUP BY Position
ORDER BY EmployeeCount DESC;

-- ==================================================
-- Orders with Customer Names
-- ==================================================
SELECT o.order_id, c.first_name, c.last_name, o.order_date, o.status FROM oders o
JOIN customers c ON o.customer_id = c.customer_id;

-- ==================================================
-- Orders Handled by Each Employees
-- ==================================================
SELECT o.order_id, e.first_name, e.last_name, o.order_date, o.status FROM orders o
JOIN employees e ON o.employee_id = e.employee_id;

-- ==================================================
-- Show Ordered Menu Items
-- ==================================================
SELECT oi.order_id, m.item_name, oi.quantity FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- ==================================================
-- Total Revenue
-- ==================================================
SELECT SUM(m.price * oi.quantity) AS TotalRevenue FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- ==================================================
-- Average Oder Value
-- ==================================================
SELECT AVG(m.price * oi.quantity) AS AverageOrderValue FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- ==================================================
-- Most Expensive Menu Item
-- ==================================================
SELECT items_name, price FROM menu_items
ORDER BY price DESC
LIMIT 1;

-- ===================================================
-- Customers who Have Completed Orders
-- ===================================================
SELECT DISTINCT c.first_name, c.last_name FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Completed';

-- ===================================================
-- Number of Orders per Customer
-- ===================================================
SELECT c.first_name, c.last_name, COUNT(o.order_id) AS total_orders FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;