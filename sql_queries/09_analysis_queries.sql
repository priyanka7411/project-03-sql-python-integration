-- ============================================
-- BUSINESS ANALYSIS QUERIES
-- ============================================

-- Query 1: Top 10 States by Revenue
SELECT 
    State,
    SUM(Sales) as total_revenue,
    COUNT(*) as num_orders,
    AVG(Sales) as avg_order_value
FROM sales
GROUP BY State
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 2: Product Category Performance
SELECT 
    Category,
    [Sub-Category],
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) as profit_margin_percent
FROM sales
GROUP BY Category, [Sub-Category]
ORDER BY total_profit DESC
LIMIT 15;

-- Query 3: Customer Purchase Frequency
SELECT 
    [Customer Name],
    COUNT(DISTINCT [Order ID]) as num_orders,
    SUM(Sales) as total_spent,
    ROUND(SUM(Sales) / COUNT(DISTINCT [Order ID]), 2) as avg_order_value
FROM sales
GROUP BY [Customer Name]
HAVING COUNT(DISTINCT [Order ID]) > 5
ORDER BY num_orders DESC
LIMIT 20;

-- Query 4: Discount Impact Analysis
SELECT 
    CASE 
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.1 THEN 'Low Discount (0-10%)'
        WHEN Discount <= 0.2 THEN 'Medium Discount (10-20%)'
        ELSE 'High Discount (>20%)'
    END as discount_category,
    COUNT(*) as order_count,
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit,
    AVG(Profit) as avg_profit
FROM sales
GROUP BY discount_category
ORDER BY total_sales DESC;
