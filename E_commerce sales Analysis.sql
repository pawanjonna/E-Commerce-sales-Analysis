create database E_commerce_sales_Analysis;
use E_commerce_sales_Analysis;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Pawan','Hyderabad','2023-01-10'),
(2,'Ravi','Chennai','2023-02-15'),
(3,'Sneha','Bangalore','2023-03-20'),
(4,'Kiran','Delhi','2023-04-05');

INSERT INTO products VALUES
(101,'Laptop','Electronics',50000),
(102,'Mobile','Electronics',20000),
(103,'Headphones','Accessories',2000),
(104,'Chair','Furniture',7000);

INSERT INTO orders VALUES
(1001,1,'2023-06-01'),
(1002,2,'2023-06-03'),
(1003,1,'2023-06-05'),
(1004,3,'2023-06-07');

INSERT INTO order_details VALUES
(1,1001,101,1),
(2,1001,103,2),
(3,1002,102,1),
(4,1003,104,1),
(5,1004,101,1);

select * from customers;
select * from products;
select * from orders;
select * from order_details;

-- Q1.Show all customers from Hyderabad
select * from customers where city='hyderabad';

-- Q2.List all products with price > 5000
select product_name,price from products where price > 5000; 

-- Q3.Find total number of orders
Select count(*) from orders;

-- Q4.Show unique product categories
select category from products group by category;

SELECT DISTINCT category
FROM products;

-- Q5.Find total sales amount for each order
select od.order_id,sum(p.price) as total_sales_amount from order_details od left join products p on od.product_id = p.product_id group by od.order_id;

SELECT 
    o.order_id,
    SUM(od.quantity * p.price) AS total_sales
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
GROUP BY o.order_id;

-- Q6.Find total quantity sold per product
select p.product_name,sum(od.quantity) as total_quantity from products p left join order_details od on p.product_id = od.product_id group by p.product_name;

-- Q7.Show orders with customer names
select c.name,o.order_id,o.order_date from customers c left join orders o on c.customer_id = o.customer_id;

-- Q8.Find customers who placed more than 1 order
SELECT 
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.order_id) > 1;

-- Q9.Find total revenue generated
select sum(od.quantity * p.price) as total_revenue from order_details od join products p on od.product_id = p.product_id;

-- Q10.Find top selling product
SELECT 
    p.product_name,
    SUM(od.quantity) AS total_sold
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;

-- Q11.Find customer who spent the most money
select c.name,sum(od.quantity * p.price) as total_spent from customers c join orders o on c.customer_id = o.customer_id 
join order_details od on o.order_id = od.order_id join products p on od.product_id = p.product_id group by c.name order by total_spent desc limit 1; 

-- Q12.Find monthly sales report
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(od.quantity * p.price) AS monthly_sales
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
GROUP BY month;