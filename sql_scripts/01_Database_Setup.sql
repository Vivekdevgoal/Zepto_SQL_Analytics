-- ==========================================
-- ZEPTO SQL ANALYTICS PROJECT
-- Database Setup
-- ==========================================

-- Create Database
CREATE DATABASE IF NOT EXISTS SQL_Project;

-- Use Database
USE SQL_Project;

-- ==========================================
-- Create Table
-- ==========================================

DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto (
    sku_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    Category VARCHAR(120),
    name VARCHAR(150),
    mrp DECIMAL(8,2),
    discountPercent INT,
    availableQuantity INT,
    discountedSellingPrice DECIMAL(8,2),
    weightInGms INT,
    outOfStock VARCHAR(7),
    quantity INT
);

-- ==========================================
-- Dataset Import
-- ==========================================


-- Verify Import

SELECT COUNT(*) AS total_records
FROM zepto;

SELECT *
FROM zepto
LIMIT 10;