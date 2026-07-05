# Lalila Thai Restaurant Database
A sample relational database project for a Thai Restaurant management system built using MySQL.
This project demonstrates data design, table relationships, sample data insertion, and SQL queries for reporting and business analysis.

## Features
- Customer Management
- Employee Management
- Menu Management
- Order Management
- Payment Records
- Restaurant Table Management

## Database Schema
The database consists of 7 tables:
- customers
- employees
- menu_items
- restaurant_tables
- orders
- order_items
- payments

## Technologies
- MySQL 8.0
- SQL
- Visual Studio Code
- draw.io
- GoodnNote

## documentation
- ERD Draft creates in GoodNote
- Final ERD designed in draw.io

## Project Structure
```
|-- Restaurant Database/
|    |-- Docs/
|    |   |--
|    |-- Screenshots/
|    |    |--
|    |-- README.md
|    |-- queries.sql
|    |-- schema.sql
|    |-- seed_data.sql
```

## Getting Started
### 0. Setting Up
mysql> ```CREATE DATABASE <database_name>;```<br>
mysql> ```USE <database_name>;```<br>
mysql> ```SHOW TABLES;```
### 1. Create the Database
mysql> ```SOURCE schema.sql```
### 2. Insert Sample Data
mysql> ```SOURCE seed_data.sql```
### 3. Execute Queries
mysql> ```Source queries.sql```

## Queries Summary
### Basic SELECT Queries
| No. | Query | Category |
|-----|-------|----------|
|  1. | Show all customers | SELECT |
|  2. | Show all employees | SELECT |
|  3. | Show all menu item | SELECT |
|  4. | Show all orders | SELECT |
|  5. | Show all order items | SELECT |
|  6. | Show all restaurant table | SELECT |
|  7. | Show all payments | SELECT |
### Filtering / WHERE Queries
| No. | Query | Category |
|-----|-------|----------|
|  8. | Show only drink menu items | WHERE |
|  9. | Show only dessert menu items | WHERE, '<' |
| 10. | Show menu items cheaper than $10 | WHERE |
| 11. | Show menu items between $10 and $20 | WHERE, BETWEEN ... AND ... |
| 12. | Show completed orders | WHERE |
| 13. | Show pending orders | WHERE |
### Sorting / ORDER BY Queries
| No. | Query | Category |
|-----|-------|----------|
| 14. | Show menu items from most expensive to cheapest | ORDER BY |
| 15. | Show menu items from cheapest to most expensive | ORDER BY |
| 16. | Show newest orders first | ORDER BY |
| 17. | Show employees by hire date | ORDER BY |
### Aggregation Functions Queries
| No. | Query | Category |
|-----|-------|----------|
| 18. | Count total customers | COUNT() |
| 19. | Count total employees | COUNT() |
| 20. | Count total menu items | COUNT() |
| 21. | Find average menu price | AVG() |
| 22. | Find highest menu price | MAX() |
| 23. | Find lowest menu price | MIN() |
| 24. | Calculate total revenue from payments | SUM() |
| 25. | Calculate average payment amount | AVG() |
### JOIN Queries
| No. | Query | Category |
|-----|-------|----------|
| 26. | Show orders with customer names | JOIN |
| 27. | Show orders with employee names | JOIN |
| 28. | Show order items with menu item names | JOIN |
| 29. | Show payments with customer names | JOIN |
| 30. | Show full order details: customer, employee, item, quantity, price | MULTI JOIN |
| 31. | Revenue by payment method | SUM(), GROUP BY |
| 32. | Total sales by menu category | SUM(), JOIN |
| 33. | Number of orders per customer | CONCAT(), COUNT(), LEFT JOIN |
### Business Analysis
| No. | Query | Category |
|-----|-------|----------|
| 34. | Find the most expensive menu item | LIMIT |
| 35. | Find the cheapest menu item | LIMIT |
| 36. | Find top 5 most expensive menu items | LIMIT |
| 37. | Find best-selling menu item by quantity | JOIN, GROUP BY, LIMIT |
| 38. | Find most popular payment method | GROUP BY, LIMIT |
| 39. | Find customers who spent more than $30 | JOIN, GROUP BY, HAVING |
| 40. | Find available restaurant tables | WHERE |
| 41. | Find reserved restaurant tables | WHERE |
### CRUD Operations
| No. | Query | Category |
|-----|-------|----------|
| 42. | Create a new customer | INSERT IGNORE INTO |
| 43. | Create a new menu item | INSERT IGNORE INTO |
| 44. | Read all customers | SELECT |
| 45. | Read all menu items | SELECT |
| 46. | Update a customer phone number | UPDATE |
| 47. | Update a menu item price | UPDATE |
| 48. | Update an order status | UPDATE |
| 49. | Delete a test customer | DELETE |
| 50. | Delete a test menu item | DELETE |
### Extra Challenges
| No. | Query | Category |
|-----|-------|----------|
| 51. | Search menu items containing "Chicken" | WHERE ... LIKE '...' |
| 52. | Search menu items containing "Thai" |WHERE ... LIKE '...' |
| 53. | Show customers without any orders | LEFT JOIN |
| 54. | Show total quantity sold per menu item | SUM, JOIN, GROUP BY |
| 55. | Show revenue per menu item | SUM, JOIN, GROUP BY |
| 56. | Show average order value from menu item prices and quantities | AVG, JOIN |

## Entity Relationship Diagram
### Final ERD
![ERD](Docs/erd.png)
### Design Sketch
![Draft](Docs/erd_draft.png)

## Preview
### Basic SELECT Queries (Query_03)
![Query_03](Screenshots/q03_select_to_see_menu_items.png)
### Filtering / WHERE Queries (Query_11)
![Query_11](Screenshots/q11_where_price_between.png)
### Sorting / ORDER BY Queries (Query_17)
![Query_17](Screenshots/q17_order_by_hire_date.png)
### Aggregation Functions Queries (Query_22)
![Query_22](Screenshots/q22_max_price.png)
### JOIN Queries (Query_30)
![Query_30](Screenshots/q30_join_order_with_customer_employee_and_menu_details.png)
### Business Analysis (Query_39)
![Query_39](Screenshots/q39_having_total_customer_spent_more_than_30.png)
### CRUD Operations (Query_43)
![Query_43](Screenshots/q43_insert_new_menu_item.png)
### Extra Challenges (Query_54)
![Query_54](Screenshots/q54_sold_quantity_of_each_item.png)

## Learning Objectives
This project was created to pratice:
- Relational database design
- Primary & Foreign Keys
- Table normalization
- SQL CRUD operations
- ```JOIN```
- ```GROUP BY```
- Aggregate Functions
- ```ORDER BY```
- Database documentation

## Author
<div align="center">
<b>Onphimol Krurjark (Jiajia)</b><br>
Bachelor of Artificial Intelligence<br>
University of Technology Sydney<br><br>
Interested in Artificial Intelligence, Machine Learning, Data Analytics, and Software Development.
</div>"# restaurant-Database" 
