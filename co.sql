   MySQL: create sample tables DROP TABLE IF EXISTS orders; DROP TABLE IF EXISTS customers;

CREATE TABLE customers ( customer_id INT AUTO_INCREMENT PRIMARY KEY, first_name VARCHAR(50), last_name VARCHAR(50), country VARCHAR(50), age INT, created_at DATE );

CREATE TABLE orders ( order_id INT AUTO_INCREMENT PRIMARY KEY, customer_id INT, order_date DATE, total DECIMAL(10,2), status VARCHAR(20), FOREIGN KEY (customer_id) REFERENCES customers(customer_id) );

   Insert sample data INSERT INTO customers (first_name, last_name, country, age, created_at) VALUES ('Alice','Smith','USA',30,'2023-01-15'), ('Bob','Jones','USA',42,'2022-11-03'), ('Carlos','Mendez','Mexico',28,'2023-02-10'), ('Diana','Lopez','Mexico',35,'2021-07-20'), ('Eva','Khan','UK',30,'2023-03-05'), ('Frank','Wright','UK',50,'2020-10-12');

INSERT INTO orders (customer_id, order_date, total, status) VALUES (1,'2023-04-01',120.50,'completed'), (1,'2023-05-10',45.00,'completed'), (2,'2022-12-01',200.00,'completed'), (3,'2023-02-15',75.25,'pending'), (3,'2023-03-01',150.00,'completed'), (4,'2021-08-05',20.00,'completed'), (5,'2023-03-20',300.00,'completed'), (6,'2020-11-01',10.00,'cancelled');

   DISTINCT: unique list of countries SELECT DISTINCT country FROM customers;

   ORDER BY: sort customers by last name then created date SELECT customer_id, first_name, last_name, country, created_at FROM customers ORDER BY last_name ASC, created_at DESC;

   GROUP BY + COUNT aggregate: number of customers per country SELECT country, COUNT(*) AS customer_count FROM customers GROUP BY country ORDER BY customer_count DESC;

   GROUP BY with multiple aggregates and HAVING SELECT country, COUNT() AS num_customers, AVG(age) AS avg_age, MIN(age) AS youngest, MAX(age) AS oldest FROM customers GROUP BY country HAVING COUNT() >= 2 ORDER BY avg_age DESC;

   Aggregates on orders per customer SELECT customer_id, COUNT(*) AS orders_count, SUM(total) AS total_spent, AVG(total) AS avg_order, MIN(total) AS smallest_order, MAX(total) AS largest_order FROM orders GROUP BY customer_id ORDER BY total_spent DESC;

   JOIN example: customer totals using JOIN and GROUP BY SELECT c.customer_id, c.first_name, c.last_name, c.country, COUNT(o.order_id) AS orders_count, SUM(o.total) AS total_spent FROM customers c JOIN orders o ON c.customer_id = o.customer_id WHERE o.status = 'completed' GROUP BY c.customer_id, c.first_name, c.last_name, c.country ORDER BY total_spent DESC;

   DISTINCT with JOIN and filter SELECT DISTINCT c.country FROM customers c JOIN orders o ON c.customer_id = o.customer_id WHERE o.total > 100;
