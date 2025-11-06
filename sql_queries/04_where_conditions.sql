-- ============================================
-- WHERE CLAUSE WITH MULTIPLE CONDITIONS
-- ============================================

-- Query 1: WHERE with AND
SELECT 
    [Product Name],
    Category,
    Sales,
    Profit
FROM sales
WHERE Category = 'Technology' 
  AND Sales > 1000
ORDER BY Sales DESC
LIMIT 10;

-- Query 2: WHERE with OR
SELECT 
    State,
    City,
    [Customer Name],
    Sales
FROM sales
WHERE State = 'California' OR State = 'Texas'
ORDER BY Sales DESC
LIMIT 10;

-- Query 3: IN operator - Multiple values
SELECT 
    State,
    COUNT(*) as order_count,
    SUM(Sales) as total_sales
FROM sales
WHERE State IN ('California', 'New York', 'Texas', 'Florida')
GROUP BY State
ORDER BY total_sales DESC;

-- Query 4: NOT IN operator
SELECT 
    Category,
    COUNT(*) as count
FROM sales
WHERE Category NOT IN ('Furniture')
GROUP BY Category;
