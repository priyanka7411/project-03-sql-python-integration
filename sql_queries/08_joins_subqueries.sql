-- ============================================
-- SUBQUERIES (Advanced)
-- ============================================

-- Query 1: Find orders above average sales
SELECT 
    [Order ID],
    [Customer Name],
    Sales
FROM sales
WHERE Sales > (SELECT AVG(Sales) FROM sales)
ORDER BY Sales DESC
LIMIT 10;

-- Query 2: Customers with above-average spending
SELECT 
    [Customer Name],
    SUM(Sales) as total_spent
FROM sales
GROUP BY [Customer Name]
HAVING SUM(Sales) > (
    SELECT AVG(customer_total) 
    FROM (
        SELECT SUM(Sales) as customer_total 
        FROM sales 
        GROUP BY [Customer Name]
    )
)
ORDER BY total_spent DESC;

-- Query 3: Products in top-performing category
SELECT 
    [Product Name],
    Category,
    SUM(Sales) as total_sales
FROM sales
WHERE Category = (
    SELECT Category
    FROM sales
    GROUP BY Category
    ORDER BY SUM(Sales) DESC
    LIMIT 1
)
GROUP BY [Product Name], Category
ORDER BY total_sales DESC
LIMIT 10;

-- Query 4: Find maximum sale in each category
SELECT 
    Category,
    MAX(Sales) as max_sale
FROM sales
GROUP BY Category;
