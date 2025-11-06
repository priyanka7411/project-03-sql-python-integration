-- ============================================
-- AGGREGATION QUERIES (SUM, AVG, COUNT, MAX, MIN)
-- ============================================

-- Query 1: Total Sales and Profit
SELECT 
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit,
    COUNT(*) as total_orders
FROM sales;

-- Query 2: Average values
SELECT 
    AVG(Sales) as avg_sales,
    AVG(Quantity) as avg_quantity,
    AVG(Profit) as avg_profit
FROM sales;

-- Query 3: MAX and MIN values
SELECT 
    MAX(Sales) as max_sale,
    MIN(Sales) as min_sale,
    MAX(Profit) as max_profit,
    MIN(Profit) as min_profit
FROM sales;

-- Query 4: Count by Category
SELECT 
    Category,
    COUNT(*) as order_count
FROM sales
GROUP BY Category;
