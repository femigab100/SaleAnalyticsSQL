use sales_analytics;
-- QUERIES ON THE SALE ANALYTICS DATABASE
-- Top 5 customers by Total Spend
SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM 
    customers c
JOIN 
    orders o
    ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, c.name
ORDER BY 
    total_spent DESC
LIMIT 5;
-- Monthly Revenue Trends
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_amount) AS monthly_revenue
FROM 
    orders
GROUP BY 
    month
ORDER BY 
    month ;
    
-- Best Selling Products (by quantity sold)
SELECT 
    p.name AS product_name,
    SUM(od.quantity) AS total_units_sold
FROM 
    order_details od
JOIN 
    products p ON od.product_id = p.product_id
GROUP BY 
    p.product_id, p.name
ORDER BY 
    total_units_sold DESC;
    
-- Regional Sales Performance 
SELECT 
    c.region,
    SUM(o.total_amount) AS total_sales
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.region
ORDER BY 
    total_sales DESC;
    
