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
('Ava', 'Davis', 'Manager', '2020-01-15'),
('Ethan', 'Garcia', 'Chef', '2019-03-22'),
('Mia', 'Rodriguez', 'Waiter', '2021-07-10'),
('Alexander', 'Martinez', 'Bartender', '2018-11-05'),
('Isabella', 'Hernandez', 'Hostess', '2022-02-18'),
('Benjamin', 'Lopez', 'Sous Chef', '2020-09-30'),
('Harper', 'Gonzalez', 'Dishwasher', '2021-12-01'),
('Elijah', 'Perez', 'Line Cook', '2019-06-14');

INSERT INTO menu_items (item_name, description, price, category) VALUES
('Margherita Pizza', 'Classic pizza with tomato sauce, mozzarella cheese, and fresh basil.', 12.99, 'Pizza'),
('Caesar Salad', 'Crisp romaine lettuce with Caesar dressing, croutons, and Parmesan cheese.', 8.99, 'Salad'),
('Spaghetti Carbonara', 'Pasta with creamy sauce, pancetta, and Parmesan cheese.', 14.99, 'Pasta'),
('Grilled Salmon', 'Fresh salmon fillet grilled to perfection with lemon butter sauce.', 18.99, 'Entree'),
('Chocolate Lava Cake', 'Warm chocolate cake with a gooey center served with vanilla ice cream.', 6.99, 'Dessert'),
('Chicken Tacos', 'Soft tortillas filled with seasoned chicken, lettuce, cheese, and salsa.', 10.99, 'Tacos'),
('Beef Burger', 'Juicy beef patty with lettuce, tomato, cheese, and special sauce on a toasted bun.', 11.99, 'Burgers'),
('Vegetable Stir Fry', 'Mixed vegetables sautéed in a savory sauce served over rice.', 13.99, 'Vegetarian');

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

INSERT INTO payments (order_id, payment_date, amount, payment_method) VALUES
(1, '2024-06-01 12:45:00', 34.97, 'Credit Card'),
(2, '2024-06-02 13:30:00', 43.97, 'Cash'),
(3, '2024-06-03 15:00:00', 6.99, 'Credit Card'),
(4, '2024-06-04 15:35:00', 32.97, 'Debit Card'),
(5, '2024-06-05 16:25:00', 11.99, 'Cash'),
(6, '2024-06-06 17:20:00', 27.98, 'Credit Card'),
(7, '2024-06-07 18:45:00', 13.99, 'Debit Card'),
(8, '2024-06-08 20:00:00', 27.98, 'Credit Card');