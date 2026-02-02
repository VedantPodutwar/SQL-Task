-- Challenge 3: Orders & Customers
-- Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount INT,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Insert customers
INSERT INTO customers VALUES
(1, 'Amit', 'Nagpur'),
(2, 'Riya', 'Pune'),
(3, 'Kunal', 'Mumbai'),
(4, 'Sneha', 'Delhi'),
(5, 'Rahul', 'Pune');

-- Insert orders
INSERT INTO orders VALUES
(101, '2025-01-05', 1200, 1),
(102, '2025-01-06', 2500, 2),
(103, '2025-01-07', 1800, 2),
(104, '2025-01-08', 3000, 3);

-- Display customer name + order amount
SELECT c.customer_name, o.amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- Find customers who never placed any order
SELECT c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Show city-wise total order amount
SELECT c.city, SUM(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;
