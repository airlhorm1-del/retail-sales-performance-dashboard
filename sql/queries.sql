-- ============================================================
-- Retail Sales Analysis — SQL Queries
-- Database: retail_sales.db (SQLite)
-- Tables: customers, products, orders
-- ============================================================

-- ------------------------------------------------------------
-- SCHEMA (for reference — tables were created via CSV import)
-- ------------------------------------------------------------
-- customers (CustomerID PK, CustomerName, Email, CustomerAge, Region, Country)
-- products  (ProductID PK, Product, Category, UnitPrice)
-- orders    (OrderID PK, CustomerID FK, ProductID FK, OrderDate,
--            Quantity, Discount, ShippingCost, PaymentMethod)

-- ------------------------------------------------------------
-- 1. Revenue by category
-- ------------------------------------------------------------
SELECT
    p.Category,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS total_revenue,
    COUNT(o.OrderID) AS total_orders
FROM orders o
JOIN products p ON o.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY total_revenue DESC;

-- ------------------------------------------------------------
-- 2. Revenue by region
-- ------------------------------------------------------------
SELECT
    c.Region,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS total_revenue
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
JOIN products p ON o.ProductID = p.ProductID
GROUP BY c.Region
ORDER BY total_revenue DESC;

-- ------------------------------------------------------------
-- 3. Top 10 best-selling products by revenue
-- ------------------------------------------------------------
SELECT
    p.Product,
    p.Category,
    SUM(o.Quantity) AS units_sold,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS total_revenue
FROM orders o
JOIN products p ON o.ProductID = p.ProductID
GROUP BY p.Product, p.Category
ORDER BY total_revenue DESC
LIMIT 10;

-- ------------------------------------------------------------
-- 4. Spend by customer age bracket
-- ------------------------------------------------------------
SELECT
    CASE
        WHEN c.CustomerAge BETWEEN 18 AND 24 THEN '18-24'
        WHEN c.CustomerAge BETWEEN 25 AND 34 THEN '25-34'
        WHEN c.CustomerAge BETWEEN 35 AND 54 THEN '35-54'
        ELSE '55+'
    END AS age_bracket,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS total_revenue,
    COUNT(DISTINCT c.CustomerID) AS customers
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
JOIN products p ON o.ProductID = p.ProductID
GROUP BY age_bracket
ORDER BY total_revenue DESC;

-- ------------------------------------------------------------
-- 5. Average shipping cost vs. revenue by country
--    (flags countries with high shipping cost relative to sales)
-- ------------------------------------------------------------
SELECT
    c.Country,
    ROUND(AVG(o.ShippingCost), 2) AS avg_shipping_cost,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS total_revenue
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
JOIN products p ON o.ProductID = p.ProductID
GROUP BY c.Country
ORDER BY avg_shipping_cost DESC;

-- ------------------------------------------------------------
-- 6. Monthly revenue trend
-- ------------------------------------------------------------
SELECT
    strftime('%Y-%m', o.OrderDate) AS month,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS total_revenue
FROM orders o
JOIN products p ON o.ProductID = p.ProductID
GROUP BY month
ORDER BY month;

-- ------------------------------------------------------------
-- 7. Top 10 customers by lifetime spend
-- ------------------------------------------------------------
SELECT
    c.CustomerName,
    c.Region,
    c.Country,
    ROUND(SUM(o.Quantity * p.UnitPrice * (1 - o.Discount)), 2) AS lifetime_spend,
    COUNT(o.OrderID) AS num_orders
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
JOIN products p ON o.ProductID = p.ProductID
GROUP BY c.CustomerID
ORDER BY lifetime_spend DESC
LIMIT 10;
