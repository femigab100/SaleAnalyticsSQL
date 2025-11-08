CREATE DATABASE sales_analytics;
USE sales_analytics;

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    region VARCHAR(50)
);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- OrderDetails Table
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
-- The Insertion
INSERT INTO customers (name, email, region) VALUES
('Alice Johnson', 'alice.j@example.com', 'North'),
('Brian Smith', 'brian.s@example.com', 'South'),
('Cynthia Lee', 'cynthia.l@example.com', 'East'),
('David Okoro', 'david.o@example.com', 'West'),
('Evelyn Adams', 'evelyn.a@example.com', 'North'),
('Frank Nwosu', 'frank.n@example.com', 'South'),
('Grace Bello', 'grace.b@example.com', 'East'),
('Henry James', 'henry.j@example.com', 'West'),
('Ifeoma Uche', 'ifeoma.u@example.com', 'North'),
('John Doe', 'john.d@example.com', 'South');

INSERT INTO products (name, category, price) VALUES
('Wireless Mouse', 'Electronics', 25.99),
('Bluetooth Speaker', 'Electronics', 49.99),
('Running Shoes', 'Footwear', 89.50),
('Leather Wallet', 'Accessories', 35.00),
('Smartphone', 'Electronics', 299.99),
('Backpack', 'Accessories', 59.99),
('T-shirt', 'Apparel', 19.99),
('Jeans', 'Apparel', 45.00),
('Wristwatch', 'Accessories', 120.00),
('Tablet', 'Electronics', 199.99);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-10-01', 75.98),
(2, '2025-08-02', 299.99),
(3, '2025-10-03', 134.50),
(4, '2025-10-04', 89.50),
(5, '2025-10-05', 120.00),
(6, '2025-10-06', 104.99),
(7, '2025-06-07', 199.99),
(8, '2025-10-08', 59.99),
(9, '2025-10-09', 45.00),
(10, '2025-10-10', 299.99);

INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 25.99),
(2, 5, 1, 299.99),
(3, 3, 1, 89.50),
(3, 4, 1, 35.00),
(4, 3, 1, 89.50),
(5, 9, 1, 120.00),
(6, 2, 1, 49.99),
(6, 6, 1, 59.99),
(7, 10, 1, 199.99),
(8, 6, 1, 59.99),
(9, 8, 1, 45.00),
(10, 5, 1, 299.99);