-- ============================================
-- GROUP BY QUERIES
-- ============================================

-- Query 1: Sales by Category
SELECT 
    Category,
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit,
    COUNT(*) as num_orders,
    AVG(Sales) as avg_sale
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;

-- Query 2: Top 10 Customers by Sales
SELECT 
    [Customer Name],
    SUM(Sales) as total_spent,
    COUNT(*) as num_orders,
    AVG(Sales) as avg_order_value
FROM sales
GROUP BY [Customer Name]
ORDER BY total_spent DESC
LIMIT 10;

-- Query 3: Sales by State
SELECT 
    State,
    SUM(Sales) as total_sales,
    COUNT(*) as order_count,
    AVG(Sales) as avg_sale
FROM sales
GROUP BY State
ORDER BY total_sales DESC
LIMIT 10;

-- Query 4: Monthly Sales (by extracting month from date)
SELECT 
    strftime('%Y-%m', [Order Date]) as month,
    SUM(Sales) as monthly_sales,
    COUNT(*) as order_count
FROM sales
GROUP BY month
ORDER BY month;
