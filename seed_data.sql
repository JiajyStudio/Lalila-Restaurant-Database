INSERT INTO customers (customer_id, first_name, last_name, email, phone) VALUES
(1, 'Emma', 'Johnson', 'emma.johnson@email.com', '0400000001'),
(2, 'Liam', 'Brown', 'liam.brown@email.com', '0400000002'),
(3, 'Olivia', 'Wilson', 'olivia.wilson@email.com', '0400000003'),
(4, 'Noah', 'Taylor', 'noah.taylor@email.com', '0400000004'),
(5, 'Sophia', 'Lee', 'sophia.lee@email.com', '0400000005'),
(6, 'James', 'Anderson', 'james.anderson@email.com', '0400000006'),
(7, 'Charlotte', 'White', 'charlotte.white@email.com', '0400000007'),
(8, 'Lucas', 'Martin', 'lucas.martin@email.com', '0400000008');

INSERT INTO employees (employee_id, first_name, last_name, position, hire_date) VALUES
(1, 'Alice', 'Nguyen', 'Manager', '2023-01-15'),
(2, 'Daniel', 'Smith', 'Waiter', '2024-02-10'),
(3, 'Grace', 'Kim', 'Head Chef', '2022-08-20'),
(4, 'Michael', 'Chan', 'Cashier', '2025-03-01'),
(5, 'Emily', 'Wilson', 'Waitress', '2024-06-12'),
(6, 'Ryan', 'Lee', 'Kitchen Hand', '2025-01-18'),
(7, 'Sophia', 'Patel', 'Barista', '2023-11-03'),
(8, 'Jacob', 'Taylor', 'Waiter', '2024-09-25'),
(9, 'Isabella', 'Martin', 'Sous Chef', '2023-05-30'),
(10, 'Ethan', 'Brown', 'Supervisor', '2022-12-08');

INSERT INTO menu_items (item_id, item_name, description, price, category) VALUES
(1, 'Spring Rolls', 'Crispy vegetable spring rolls served with sweet chilli sauce', 8.50, 'Appetizer'),
(2, 'Chicken Satay', 'Grilled chicken skewers served with peanut sauce', 10.90, 'Appetizer'),
(3, 'Fish Cakes', 'Thai-style fish cakes with cucumber relish', 11.50, 'Appetizer'),
(4, 'Crispy Tofu', 'Deep-fried tofu served with sweet chilli sauce', 8.90, 'Appetizer'),

(5, 'Tom Yum Goong', 'Spicy and sour prawn soup with lemongrass and lime', 16.50, 'Soup'),
(6, 'Tom Kha Chicken', 'Coconut soup with chicken, galangal and mushrooms', 15.90, 'Soup'),

(7, 'Som Tum Thai', 'Green papaya salad with lime, chilli and peanuts', 14.50, 'Salad'),
(8, 'Larb Chicken', 'Minced chicken salad with herbs and roasted rice powder', 15.50, 'Salad'),
(9, 'Thai Beef Salad', 'Grilled beef salad with chilli lime dressing', 17.90, 'Salad'),

(10, 'Pad Thai', 'Stir-fried rice noodles with prawns, egg and peanuts', 18.90, 'Main'),
(11, 'Pad See Ew', 'Stir-fried flat rice noodles with beef and Chinese broccoli', 18.50, 'Main'),
(12, 'Pad Kra Pao Chicken', 'Stir-fried chicken with basil, chilli and rice', 18.90, 'Main'),
(13, 'Green Curry Chicken', 'Thai green curry with chicken and jasmine rice', 19.50, 'Main'),
(14, 'Red Curry Beef', 'Thai red curry with beef and vegetables', 20.50, 'Main'),
(15, 'Massaman Curry Beef', 'Mild curry with beef, potato and peanuts', 21.00, 'Main'),
(16, 'Thai Fried Rice', 'Fried rice with chicken, egg and vegetables', 17.90, 'Main'),

(17, 'Khao Soi Chicken', 'Northern Thai coconut curry noodle soup with chicken', 19.90, 'Local Specialties'),
(18, 'Sai Ua with Sticky Rice', 'Northern Thai sausage served with sticky rice', 16.90, 'Local Specialties'),
(19, 'Nam Prik Noom Set', 'Northern chilli dip served with vegetables and sticky rice', 15.90, 'Local Specialties'),
(20, 'Kua Kling Pork', 'Southern dry curry stir-fried pork with herbs', 20.90, 'Local Specialties'),
(21, 'Boat Noodles', 'Thai-style noodle soup with rich broth', 17.90, 'Local Specialties'),

(22, 'Jasmine Rice', 'Steamed jasmine rice', 3.50, 'Extra'),
(23, 'Sticky Rice', 'Traditional Thai sticky rice', 4.00, 'Extra'),
(24, 'Fried Egg', 'Crispy fried egg', 3.00, 'Extra'),
(25, 'Extra Chicken', 'Additional chicken portion', 4.50, 'Extra'),
(26, 'Extra Prawns', 'Additional prawn portion', 6.00, 'Extra'),

(27, 'Mango Sticky Rice', 'Sweet sticky rice with mango and coconut cream', 12.50, 'Dessert'),
(28, 'Coconut Ice Cream', 'Coconut ice cream served with peanuts', 8.90, 'Dessert'),
(29, 'Fried Banana', 'Crispy fried banana with honey', 9.50, 'Dessert'),

(30, 'Thai Milk Tea', 'Traditional Thai iced milk tea', 6.50, 'Drink'),
(31, 'Thai Lemon Tea', 'Iced Thai lemon tea', 6.20, 'Drink'),
(32, 'Lemongrass Tea', 'Refreshing iced lemongrass tea', 5.90, 'Drink'),
(33, 'Coconut Water', 'Fresh coconut water', 5.90, 'Drink'),
(34, 'Coke', 'Soft drink', 4.50, 'Drink'),
(35, 'Sprite', 'Soft drink', 4.50, 'Drink');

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