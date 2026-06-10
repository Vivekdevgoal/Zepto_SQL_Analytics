-- ==========================================================
-- ZEPTO SQL ANALYTICS PROJECT
-- BUSINESS ANALYSIS
-- ==========================================================


-- ==========================================================
-- SECTION 1: PRODUCT PORTFOLIO ANALYSIS
-- ==========================================================

-- 1. How many products are available?
SELECT COUNT(*) AS total_products
FROM zepto;

-- 2. How many categories exist?
SELECT COUNT(DISTINCT Category) AS total_categories
FROM zepto;

-- 3. Which categories contain the most products?
SELECT
    Category,
    COUNT(*) AS total_products
FROM zepto
GROUP BY Category
ORDER BY total_products DESC;

-- 4. What are the top 10 most expensive products?
SELECT
    name,
    mrp
FROM zepto
ORDER BY mrp DESC
LIMIT 10;

-- 5. What are the top 10 cheapest products?
SELECT
    name,
    discountedSellingPrice
FROM zepto
ORDER BY discountedSellingPrice
LIMIT 10;


-- ==========================================================
-- SECTION 2: PRICING & DISCOUNT ANALYSIS
-- ==========================================================

-- 6. What is the average discount across all products?
SELECT
    ROUND(AVG(discountPercent), 2) AS avg_discount_percent
FROM zepto;

-- 7. Which products offer the highest discounts?
SELECT
    name,
    discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- 8. Which categories provide the highest average discounts?
SELECT
    Category,
    ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY Category
ORDER BY avg_discount DESC;

-- 9. Which categories have the highest average MRP?
SELECT
    Category,
    ROUND(AVG(mrp), 2) AS avg_mrp
FROM zepto
GROUP BY Category
ORDER BY avg_mrp DESC;

-- 10. Which categories have the highest average selling price?
SELECT
    Category,
    ROUND(AVG(discountedSellingPrice), 2) AS avg_selling_price
FROM zepto
GROUP BY Category
ORDER BY avg_selling_price DESC;

-- 11. Which products generate the highest customer savings?
SELECT
    name,
    mrp,
    discountedSellingPrice,
    (mrp - discountedSellingPrice) AS savings
FROM zepto
ORDER BY savings DESC
LIMIT 10;


-- ==========================================================
-- SECTION 3: INVENTORY & STOCK MANAGEMENT
-- ==========================================================

-- 12. How many products are currently out of stock?
SELECT
    COUNT(*) AS out_of_stock_products
FROM zepto
WHERE outOfStock = 1;

-- 13. Which categories have the highest number of out-of-stock products?
SELECT
    Category,
    COUNT(*) AS out_of_stock_count
FROM zepto
WHERE outOfStock = 1
GROUP BY Category
ORDER BY out_of_stock_count DESC;

-- 14. What is the total inventory available in each category?
SELECT
    Category,
    SUM(availableQuantity) AS total_inventory
FROM zepto
GROUP BY Category
ORDER BY total_inventory DESC;

-- 15. Which products have the highest inventory levels?
SELECT
    name,
    availableQuantity
FROM zepto
ORDER BY availableQuantity DESC
LIMIT 10;

-- 16. What is the average product weight by category?
SELECT
    Category,
    ROUND(AVG(weightInGms), 2) AS avg_weight
FROM zepto
GROUP BY Category
ORDER BY avg_weight DESC;

-- 17. Which categories have the highest stockout rates?
SELECT
    Category,
    ROUND(
        100 * SUM(CASE WHEN outOfStock = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS stockout_rate
FROM zepto
GROUP BY Category
ORDER BY stockout_rate DESC;


-- ==========================================================
-- SECTION 4: REVENUE & INVENTORY VALUE ANALYSIS
-- ==========================================================

-- 18. Which products have the highest revenue potential?
SELECT
    name,
    availableQuantity * discountedSellingPrice AS revenue_potential
FROM zepto
ORDER BY revenue_potential DESC
LIMIT 10;

-- 19. Which categories generate the highest revenue potential?
SELECT
    Category,
    SUM(availableQuantity * discountedSellingPrice) AS revenue_potential
FROM zepto
GROUP BY Category
ORDER BY revenue_potential DESC;

-- 20. Which categories contribute the most inventory value?
SELECT
    Category,
    SUM(availableQuantity * discountedSellingPrice) AS inventory_value
FROM zepto
GROUP BY Category
ORDER BY inventory_value DESC;


-- ==========================================================
-- SECTION 5: ADVANCED SQL ANALYSIS
-- ==========================================================

-- 21. Rank products within each category based on selling price.
SELECT
    *,
    RANK() OVER (
        PARTITION BY Category
        ORDER BY discountedSellingPrice DESC
    ) AS price_rank
FROM zepto;

-- 22. Identify the most premium product in each category.
WITH ranked_products AS (
    SELECT name, category, mrp,
        ROW_NUMBER() OVER (
            PARTITION BY Category
            ORDER BY discountedSellingPrice DESC
        ) AS rn
    FROM zepto
)
SELECT *
FROM ranked_products
WHERE rn = 1;

-- 23. Find products priced above their category average.
SELECT
    z.name,
    z.Category,
    z.mrp
FROM zepto z
WHERE z.mrp > (
    SELECT AVG(mrp)
    FROM zepto
    WHERE Category = z.Category
);