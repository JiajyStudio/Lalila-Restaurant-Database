INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Emma', 'Johnson', 'emma.johnson@email.com', '0400000001'),
('Liam', 'Brown', 'liam.brown@email.com', '0400000002'),
('Olivia', 'Wilson', 'olivia.wilson@email.com', '0400000003'),
('Noah', 'Taylor', 'noah.taylor@email.com', '0400000004'),
('Sophia', 'Lee', 'sophia.lee@email.com', '0400000005'),
('James', 'Anderson', 'james.anderson@email.com', '0400000006'),
('Charlotte', 'White', 'charlotte.white@email.com', '0400000007'),
('Lucas', 'Martin', 'lucas.martin@email.com', '0400000008');

INSERT INTO employees (first_name, last_name, position, hire_date) VALUES
('Alice', 'Nguyen', 'Manager', '2023-01-15'),
('Daniel', 'Smith', 'Waiter', '2024-02-10'),
('Grace', 'Kim', 'Head Chef', '2022-08-20'),
('Michael', 'Chan', 'Cashier', '2025-03-01'),
('Emily', 'Wilson', 'Waitress', '2024-06-12'),
('Ryan', 'Lee', 'Kitchen Hand', '2025-01-18'),
('Sophia', 'Patel', 'Barista', '2023-11-03'),
('Jacob', 'Taylor', 'Waiter', '2024-09-25'),
('Isabella', 'Martin', 'Sous Chef', '2023-05-30'),
('Ethan', 'Brown', 'Supervisor', '2022-12-08');

INSERT INTO menu_items (item_name, description, price, category) VALUES
('Pad Thai', 'Stir-fried rice noodles with prawns', 18.90, 'Main'),
('Green Curry', 'Chicken green curry with rice', 19.50, 'Main'),
('Tom Yum Soup', 'Spicy Thai soup with prawns', 15.50, 'Soup'),
('Thai Fried Rice', 'Fried rice with chicken', 17.90, 'Main'),
('Spring Rolls', 'Vegetable spring rolls', 8.50, 'Appetizer'),
('Chicken Satay', 'Grilled chicken skewers', 10.90, 'Appetizer'),
('Thai Milk Tea', 'Traditional Thai iced milk tea', 6.50, 'Drink'),
('Coconut Juice', 'Fresh coconut juice', 5.90, 'Drink'),
('Mango Sticky Rice', 'Sweet sticky rice with mango', 12.50, 'Dessert'),
('Coke', 'Soft drink', 4.50, 'Drink');

INSERT INTO orders (customer_id, employee_id, order_date, status) VALUES
(1, 1, '2024-06-01 12:30:00', 'Completed'),
(2, 2, '2024-06-02 13:15:00', 'Completed'),
(3, 3, '2024-06-03 14:45:00', 'Pending'),
(4, 4, '2024-06-04 15:20:00', 'Completed'),
(5, 5, '2024-06-05 16:10:00', 'Cancelled'),
(6, 6, '2024-06-06 17:05:00', 'Completed'),
(7, 7, '2024-06-07 18:30:00', 'Pending'),
(8, 8, '2024-06-08 19:45:00', 'Completed');

INSERT INTO order_items (order_id, item_id, quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(2, 4, 2),
(3, 5, 1),
(4, 6, 3),
(5, 7, 1),
(6, 8, 2);

INSERT INTO restaurant_tables (table_number, seats, status) VALUES
(1, 4, 'Available'),
(2, 2, 'Occupied'),
(3, 6, 'Available'),
(4, 4, 'Reserved'),
(5, 2, 'Available'),
(6, 8, 'Occupied'),
(7, 4, 'Available'),
(8, 2, 'Reserved');

INSERT INTO payments (order_id, payment_date, amount, payment_method) VALUES
(1, '2024-06-01 12:45:00', 34.97, 'Credit Card'),
(2, '2024-06-02 13:30:00', 43.97, 'Cash'),
(3, '2024-06-03 15:00:00', 6.99, 'Credit Card'),
(4, '2024-06-04 15:35:00', 32.97, 'Debit Card'),
(5, '2024-06-05 16:25:00', 11.99, 'Cash'),
(6, '2024-06-06 17:20:00', 27.98, 'Credit Card'),
(7, '2024-06-07 18:45:00', 13.99, 'Debit Card'),
(8, '2024-06-08 20:00:00', 27.98, 'Credit Card');