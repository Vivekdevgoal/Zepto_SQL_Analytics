-- ==========================================
-- ZEPTO SQL ANALYTICS PROJECT
-- Exploratory Data Analysis (EDA)
-- ==========================================

USE sql_project;

-- ==========================================
-- Dataset Overview
-- ==========================================

-- Total Products
SELECT COUNT(*) AS total_products
FROM zepto;

-- Total Categories
SELECT COUNT(DISTINCT Category) AS total_categories
FROM zepto;

-- Dataset Preview
SELECT *
FROM zepto
LIMIT 10;

-- Table Structure
DESCRIBE zepto;

-- ==========================================
-- Category Exploration
-- ==========================================

-- Products per Category
SELECT Category,
       COUNT(*) AS total_products
FROM zepto
GROUP BY Category
ORDER BY total_products DESC;

-- ==========================================
-- Price Exploration
-- ==========================================

-- Minimum, Maximum and Average MRP
SELECT MIN(mrp) AS min_mrp,
       MAX(mrp) AS max_mrp,
       ROUND(AVG(mrp),2) AS avg_mrp
FROM zepto;

-- Minimum, Maximum and Average Selling Price
SELECT MIN(discountedSellingPrice) AS min_price,
       MAX(discountedSellingPrice) AS max_price,
       ROUND(AVG(discountedSellingPrice),2) AS avg_price
FROM zepto;

-- ==========================================
-- Inventory Exploration
-- ==========================================

-- Total Inventory Available
SELECT SUM(availableQuantity) AS total_inventory
FROM zepto;

-- Stock Status Distribution
SELECT outOfStock,
       COUNT(*) AS product_count
FROM zepto
GROUP BY outOfStock;

-- ==========================================
-- Discount Exploration
-- ==========================================

-- Discount Statistics
SELECT MIN(discountPercent) AS min_discount,
       MAX(discountPercent) AS max_discount,
       ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto;