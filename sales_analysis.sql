-- Create Database
CREATE DATABASE sales_project;
USE sales_project;

-- Create Table
CREATE TABLE sales_data (
    date DATE,
    product VARCHAR(50),
    category VARCHAR(50),
    region VARCHAR(50),
    sales INT,
    quantity INT
);

-- Insert Data
INSERT INTO sales_data VALUES
('2024-01-01','Laptop','Tech','North',50000,2),
('2024-01-02','Mobile','Tech','South',20000,3),
('2024-01-03','Chair','Furniture','East',5000,5),
('2024-01-04','Table','Furniture','West',8000,2),
('2024-01-05','Laptop','Tech','North',55000,1),
('2024-01-06','Mobile','Tech','East',18000,2),
('2024-01-07','Chair','Furniture','South',6000,4),
('2024-01-08','Table','Furniture','West',9000,3);

-- Total Sales
SELECT SUM(sales) FROM sales_data;

-- Sales by Product
SELECT product, SUM(sales)
FROM sales_data
GROUP BY product;

-- Sales by Region
SELECT region, SUM(sales)
FROM sales_data
GROUP BY region;

-- Category-wise Sales
SELECT category, SUM(sales)
FROM sales_data
GROUP BY category;

-- Top Selling Product
SELECT product, SUM(sales) AS total
FROM sales_data
GROUP BY product
ORDER BY total DESC
LIMIT 1;