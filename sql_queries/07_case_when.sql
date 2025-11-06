-- ============================================
-- CASE WHEN - CONDITIONAL LOGIC
-- ============================================

-- Query 1: Profitable vs Loss-making orders
SELECT 
    CASE 
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss'
        ELSE 'Break-even'
    END as order_type,
    COUNT(*) as count,
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit
FROM sales
GROUP BY order_type;

-- Query 2: Sales categories (Low, Medium, High)
SELECT 
    [Order ID],
    Sales,
    CASE 
        WHEN Sales < 100 THEN 'Low'
        WHEN Sales BETWEEN 100 AND 500 THEN 'Medium'
        ELSE 'High'
    END as sales_category
FROM sales
LIMIT 20;

-- Query 3: Customer segments by spending
SELECT 
    [Customer Name],
    SUM(Sales) as total_spent,
    CASE 
        WHEN SUM(Sales) > 10000 THEN 'VIP'
        WHEN SUM(Sales) > 5000 THEN 'Premium'
        WHEN SUM(Sales) > 1000 THEN 'Regular'
        ELSE 'New'
    END as customer_segment
FROM sales
GROUP BY [Customer Name]
ORDER BY total_spent DESC
LIMIT 20;

-- Query 4: Product performance classification
SELECT 
    Category,
    [Product Name],
    SUM(Sales) as total_sales,
    SUM(Profit) as total_profit,
    CASE 
        WHEN SUM(Profit) > 5000 THEN 'Star Product'
        WHEN SUM(Profit) > 1000 THEN 'Good Product'
        WHEN SUM(Profit) > 0 THEN 'Average Product'
        ELSE 'Loss-Making Product'
    END as product_classification
FROM sales
GROUP BY Category, [Product Name]
ORDER BY total_profit DESC
LIMIT 20;
