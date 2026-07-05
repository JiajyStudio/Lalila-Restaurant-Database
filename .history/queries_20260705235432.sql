-- ==================================================
-- View Customers
-- ==================================================
SELECT * FROM Customers;

-- ===================================================
-- View Menu Items
-- ===================================================
SELECT * FROM MenuItems;

-- ==================================================
-- Show Only Desserts
-- =================================================
SELECT * FROM MenuItems
WHERE Category = 'Dessert';

-- ==================================================
-- Menu Sorted by PRICE
-- ==================================================
SELECT * FROM MenuItems
ORDER BY Price ASC;

-- ==================================================
-- Find Menu Cheaper Than $10
-- ==================================================
SELECT items_name, price FROM MenuItems
WHERE Price < 10.00;

-- ==================================================
-- Count Menu Items in Each Category
-- ==================================================
SELECT Category, COUNT(*) AS ItemCount FROM MenuItems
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
SELECT items_name, price FROM MenuItems
ORDER BY price DESC
LIMIT 1;

