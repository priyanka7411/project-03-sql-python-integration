-- ============================================
-- BASIC SELECT QUERIES
-- ============================================

-- Query 1: Select all columns, first 5 rows
SELECT * 
FROM sales 
LIMIT 5;

-- Query 2: Select specific columns
SELECT 
    [Order ID],
    [Customer Name],
    Category,
    Sales,
    Profit
FROM sales
LIMIT 10;

-- Query 3: COUNT total records
SELECT COUNT(*) as total_records
FROM sales;

-- Query 4: Select DISTINCT categories
SELECT DISTINCT Category
FROM sales;

-- Query 5: WHERE clause - Filter by category
SELECT 
    [Product Name],
    [Sub-Category],
    Sales,
    Profit
FROM sales
WHERE Category = 'Technology'
LIMIT 10;
