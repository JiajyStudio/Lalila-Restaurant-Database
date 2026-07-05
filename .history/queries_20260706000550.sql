-- ==================================================
-- 1. View Customers
-- ==================================================
SELECT * FROM Customers;

-- ===================================================
-- 2. View Menu Items
-- ===================================================
SELECT * FROM menu_items;

-- ==================================================
-- 3. Show Only Desserts
-- =================================================
SELECT * FROM menu_items
WHERE Category = 'Dessert';

-- ==================================================
-- 4. Menu Sorted by PRICE
-- ==================================================
SELECT * FROM menu_items
ORDER BY Price ASC;

-- ==================================================
-- 5. Find Menu Items Cheaper Than $10
-- ==================================================
SELECT items_name, price FROM menu_items
WHERE Price < 10.00;

-- ==================================================
-- 6. Count Menu Items in Each Category
-- ==================================================
SELECT Category, COUNT(*) AS Item_Count FROM menu_items
GROUP BY Category
ORDER BY Category ASC;

-- ==================================================
-- 7. Count Employees by Position
-- ==================================================
SELECT Position, COUNT(*) AS Employee_Count FROM Employees
GROUP BY Position
ORDER BY Employee_Count DESC;

-- ==================================================
-- 8. Orders with Customer Names
-- ==================================================
SELECT o.order_id, c.first_name, c.last_name, o.order_date, o.status FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- ==================================================
-- 9. Orders Handled by Each Employees
-- ==================================================
SELECT o.order_id, e.first_name, e.last_name, o.order_date, o.status FROM orders o
JOIN employees e ON o.employee_id = e.employee_id;

-- ==================================================
-- 10. Show Ordered Menu Items
-- ==================================================
SELECT oi.order_id, m.item_name, oi.quantity FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- ==================================================
-- 11. Total Revenue
-- ==================================================
SELECT SUM(m.price * oi.quantity) AS Total_Revenue FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- ==================================================
-- 12. Average Oder Value
-- ==================================================
SELECT AVG(m.price * oi.quantity) AS Average_Order_Value FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- ==================================================
-- 13. Most Expensive Menu Item
-- ==================================================
SELECT items_name, price FROM menu_items
ORDER BY price DESC
LIMIT 1;

-- ===================================================
-- 14. Customers who Have Completed Orders
-- ===================================================
SELECT DISTINCT c.first_name, c.last_name FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Completed';

-- ===================================================
-- 15. Number of Orders per Customer
-- ===================================================
SELECT c.first_name, c.last_name, COUNT(o.order_id) AS total_orders FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- ===================================================
-- 16. Revenue by Payment Method
-- ===================================================
SELECT payment_method, SUM(amount) AS total_revenue FROM payments
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- ===================================================
-- 17. Number of Menu Items per Category
-- ===================================================
SELECT category, COUNT(*) AS item_count FROM menu_items
GROUP BY category
ORDER BY item_count DESC;

-- ===================================================
-- 18. Customers who Spent More Than $30
-- ===================================================
SELECT c.first_name, c.last_name, p.amount AS total_spent FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
WHERE p.amount > 30.00;

-- ===================================================
-- 19. Tables That Are Available
-- ===================================================
SELECT table_number, seats FROM restaurant_tables
WHERE status = 'Available';

-- ===================================================
-- 20. Orders with Payment Information
-- ===================================================
SELECT o.order_id, c.first_name, p.amount, p.payment_method FROM orders o
JOIN customers c ON o.customers_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id;