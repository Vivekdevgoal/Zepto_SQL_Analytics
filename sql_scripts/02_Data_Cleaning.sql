-- ==========================================
-- ZEPTO SQL ANALYTICS PROJECT
-- Data Cleaning
-- ==========================================

USE SQL_Project;

SET SESSION sql_safe_updates = 0;

-- ==========================================
-- 1. Check for Null Values
-- ==========================================

SELECT *
FROM zepto
WHERE name IS NULL;

-- ==========================================
-- 2. Check for Duplicate Products
-- ==========================================

SELECT name,
       COUNT(*) AS duplicate_count
FROM zepto
GROUP BY name
HAVING COUNT(*) > 1;

-- ==========================================
-- 3. Standardize Category Names
-- Remove Leading and Trailing Spaces
-- ==========================================

UPDATE zepto
SET Category = TRIM(Category);

-- ==========================================
-- 4. Identify Invalid Product Prices
-- ==========================================

SELECT *
FROM zepto
WHERE mrp <= 0;

-- Remove Invalid Records

DELETE FROM zepto
WHERE mrp <= 0;

-- ==========================================
-- 5. Convert Prices from Paise to Rupees
-- ==========================================

UPDATE zepto
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

-- ==========================================
-- 6. Validate Selling Prices
-- Selling Price Should Not Exceed MRP
-- ==========================================

SELECT *
FROM zepto
WHERE discountedSellingPrice > mrp;

-- ==========================================
-- 7. Examine Stock Status Values
-- ==========================================

SELECT DISTINCT outOfStock
FROM zepto;

-- ==========================================
-- 8. Convert Stock Status to Numeric
-- ==========================================

ALTER TABLE zepto
ADD OutOfStock_Int INT;

UPDATE zepto
SET OutOfStock_Int =
CASE
    WHEN outOfStock = 'true' THEN 1
    WHEN outOfStock = 'false' THEN 0
    ELSE NULL
END;

-- ==========================================
-- 9. Verify Conversion
-- ==========================================

SELECT outOfStock,
       OutOfStock_Int
FROM zepto
LIMIT 20;

-- ==========================================
-- 10. Replace Original Column
-- ==========================================

ALTER TABLE zepto DROP COLUMN outOfStock;

ALTER TABLE zepto
CHANGE OutOfStock_Int outOfStock INT;

-- ==========================================
-- 11. Final Validation
-- ==========================================

SELECT COUNT(*) AS total_records
FROM zepto;

SELECT *
FROM zepto
LIMIT 10;