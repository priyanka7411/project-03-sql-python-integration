-- ============================================
-- ADVANCED FILTERING TECHNIQUES
-- ============================================

-- Query 1: BETWEEN operator (range filtering)
SELECT 
    [Order ID],
    [Product Name],
    Sales,
    Profit
FROM sales
WHERE Sales BETWEEN 100 AND 500
LIMIT 10;

-- Query 2: LIKE operator (pattern matching)
-- Find products with 'Phone' in the name
SELECT 
    [Product Name],
    Category,
    Sales,
    Quantity
FROM sales
WHERE [Product Name] LIKE '%Phone%'
LIMIT 10;

-- Query 3: Multiple LIKE patterns
SELECT 
    [Product Name],
    Sales
FROM sales
WHERE [Product Name] LIKE '%Chair%' 
   OR [Product Name] LIKE '%Table%'
LIMIT 10;

-- Query 4: IS NULL / IS NOT NULL
SELECT 
    COUNT(*) as records_with_discount
FROM sales
WHERE Discount > 0;
