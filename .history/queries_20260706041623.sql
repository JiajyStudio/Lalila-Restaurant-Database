-- ===============================================================
-- Author:		Onphimol Krurjark
-- Create date: 2026-06-01
-- Description:	SQL queries for the restaurant management system
-- ===============================================================

-- ===============================================================
-- Basic SELECT Queries
-- ===============================================================

-- 1. Show all customers
SELECT * FROM customers;

-- 2. Show all employees
SELECT * FROM employees;

-- 3. Show all menu items
SELECT * FROM menu_items;

-- 4. Show all orders
SELECT * FROM orders;

-- 5. Show all order items
SELECT * FROM order_items;

-- 6. Show all restaurant tables
SELECT * FROM restaurant_tables;

-- 7. Show all payments
SELECT * FROM payments;

-- ===============================================================
-- Filtering / WHERE Queries
-- ===============================================================

-- 8. Show only drink menu items
SELECT * FROM menu_items
WHERE category = 'Drink';

-- 9. Show only dessert menu items
SELECT * FROM menu_items
WHERE category = 'Dessert';

-- 10. Show menu item prices cheaper than $10
SELECT * FROM menu_items
WHERE price < 10.00;

-- 11. Show menu items between $10 and $20
SELECT * FROM menu_items
WHERE price BETWEEN 10.00 AND 20.00;

-- 12. Show completed orders
SELECT * FROM orders
WHERE status = 'completed';

-- 13. Show pending orders
SELECT * FROM orders
WHERE status = 'pending';

-- ================================================================
-- Sorting / ORDER BY Queries
-- ================================================================

-- 14. Show menu items from CHEAPEST to MOST EXPENSIVE
SELECT * FROM menu_items
ORDER BY price ASC;

-- 15. Show menu items from MOST EXPENSIVE to CHEAPEST
SELECT * FROM menu_items
ORDER BY price DESC;

-- 16. Show newest orders first
SELECT * FROM orders
ORDER BY order_date DESC;

-- 17. Show emplees by hire date from OLDEST to NEWEST
SELECT * FROM employees
ORDER BY hire_date ASC;

-- ===============================================================
-- Aggregation Functions Queries
-- ===============================================================

-- 18. Count total number of customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 19. Count total number of employees
SELECT COUNT(*) AS total_employees FROM employees;

-- 20. Count total number of menu items
SELECT COUNT(*) AS total_menu_items FROM menu_items;

-- 21. Calculate the average price of all menu items
SELECT AVG(price) AS average_price FROM menu_items;

-- 22. Find the most expensive menu item
SELECT MAX(price) AS max_price FROM menu_items;

-- 23. Find the least expensive menu item
SELECT MIN(price) AS min_price FROM menu_items;

-- 24. Calculate the total revenue from all payments
SELECT SUM(amount) AS total_revenue FROM payments;

-- 25.Calculate average payment amount
SELECT AVG(amount) AS average_payment FROM payments;

-- ================================================================
-- JOIN Queries
-- ================================================================

-- 26. Show orders with customer names
SELECT o.order_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name, o.order_date, o.status FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- 27. Show orders with employee names
SELECT o.order_id, CONCAT(e.first_name, ' ', e.last_name) AS employee_name, o.order_date, o.status FROM orders o
JOIN employees e ON o.employee_id = e.employee_id;

-- 28. Show order items with menu item names
SELECT oi.order_item_id, m.item_name, oi.quantity, m.price FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;

-- 29. Show payments with customer names
SELECT p.payment_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name, p.amount, p.payment_date FROM payments p
JOIN orders o ON p.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id;

-- 30. Show full order details: customer, employee, item, quantity, price
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    m.item_name, oi.quantity, m.price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN menu_items m ON oi.item_id = m.item_id;

-- 31. Revenue by payment method
SELECT p.payment_method, SUM(p.amount) AS total_revenue FROM payments p
GROUP BY p.payment_method;

-- 32. Total sales by menu category
SELECT m.category, SUM(oi.quantity * m.price) AS total_sales FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.category;

-- 33. Number of orders per customer
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name;

-- ================================================================
-- Business Analysis
-- ================================================================

-- 34. Find the most expensive menu item
SELECT item_name, price FROM menu_items
ORDER BY price DESC
LIMIT 1;

-- 35. Find the cheapest menu item
SELECT item_name, price FROM menu_items
ORDER BY price ASC
LIMIT 1;

-- 36. Find top 5 most expensive menu items
SELECT item_name, price FROM menu_items
ORDER BY price DESC
LIMIT 5;

-- 37. Find best-selling menu item by quantity
SELECT m.item_name, SUM(oi.quantity) AS total_quantity FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.item_name
ORDER BY total_quantity DESC
LIMIT 1;

-- 38. Find most popular payment method
SELECT payment_method, COUNT(*) AS frequency FROM payments
GROUP BY payment_method
ORDER BY frequency DESC
LIMIT 1;

-- 39. Find customers who spent more than $30
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_id, customer_name
HAVING total_spent > 30;

-- 40. Find available restaurant tables
SELECT table_id FROM restaurant_tables
WHERE status = 'Available';

-- 41. Find reserved restaurant tables
SELECT table_id FROM restaurant_tables
WHERE status = 'Reserved';

-- ================================================================
-- CRUD Operations
-- ================================================================

-- 42. Create a new customer
INSERT IGNORE INTO customers (first_name, last_name, email, phone)
VALUES ('John', 'Doe', 'john.doe@example.com', '123-456-7890');

-- 43. Create a new menu item
INSERT IGNORE INTO menu_items (item_name, description, price, category)
VALUES ('Spaghetti', 'Delicious pasta dish', 12.99, 'Main Course');

-- 44. Read all customers
SELECT * FROM customers;

-- 45. Read all menu items
SELECT * FROM menu_items;

-- 46. Update a customer phone number
UPDATE customers
SET phone = '098-765-4321'
WHERE customer_id = 1;

-- 47. Update a menu item price
UPDATE menu_items
SET price = 14.99
WHERE item_id = 1;

-- 48. Update an order status
UPDATE orders
SET status = 'Delivered'
WHERE order_id = 1;

-- 49. Delete a test customer
INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Test', 'Customer', 'test.customer@email.com', '0499999999');
DELETE FROM customers
WHERE email = 'test.customer@email.com';

-- 50. Delete a test menu item
INSERT INTO menu_items (item_name, description, price, category)
VALUES ('Test Menu Item', 'Temporary item for DELETE example', 9.99, 'Test');
DELETE FROM menu_items
WHERE item_name = 'Test Menu Item';

-- ================================================================
-- Extra Challenges
-- ================================================================

-- 51. Search menu items containing "Chicken"
SELECT * FROM menu_items
WHERE item_name LIKE '%Chicken%';

-- 52. Search menu items containing "Thai"
SELECT * FROM menu_items
WHERE item_name LIKE '%Thai%';

-- 53. Show customers without any orders
SELECT * FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;

-- 54. Show total quantity sold per menu item
SELECT m.item_name, SUM(oi.quantity) AS total_quantity FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.item_name;

-- 55. Show revenue per menu item
SELECT m.item_name, SUM(oi.quantity * m.price) AS total_revenue FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.item_name;

-- 56. Show average order value from menu item prices and quantities
SELECT AVG(oi.quantity * m.price) AS average_order_value FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id;