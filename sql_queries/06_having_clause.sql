-- ============================================
-- HAVING CLAUSE (Filter after GROUP BY)
-- ============================================

-- Query 1: Customers who spent MORE than $5000
SELECT 
    [Customer Name],
    SUM(Sales) as total_spent,
    COUNT(*) as num_orders
FROM sales
GROUP BY [Customer Name]
HAVING SUM(Sales) > 5000
ORDER BY total_spent DESC;

-- Query 2: States with more than 500 orders
SELECT 
    State,
    COUNT(*) as order_count,
    SUM(Sales) as total_sales
FROM sales
GROUP BY State
HAVING COUNT(*) > 500
ORDER BY order_count DESC;

-- Query 3: Categories with average sale > $200
SELECT 
    Category,
    AVG(Sales) as avg_sale,
    COUNT(*) as num_orders
FROM sales
GROUP BY Category
HAVING AVG(Sales) > 200;

-- Query 4: Products sold more than 100 times
SELECT 
    [Product Name],
    COUNT(*) as times_sold,
    SUM(Quantity) as total_quantity
FROM sales
GROUP BY [Product Name]
HAVING COUNT(*) > 100
ORDER BY times_sold DESC;
