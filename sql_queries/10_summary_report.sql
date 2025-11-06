-- ============================================
-- EXECUTIVE SUMMARY REPORT QUERY
-- ============================================

-- Complete Business Overview
SELECT 
    'Total Sales' as metric,
    ROUND(SUM(Sales), 2) as value
FROM sales

UNION ALL

SELECT 
    'Total Profit' as metric,
    ROUND(SUM(Profit), 2) as value
FROM sales

UNION ALL

SELECT 
    'Total Orders' as metric,
    COUNT(*) as value
FROM sales

UNION ALL

SELECT 
    'Unique Customers' as metric,
    COUNT(DISTINCT [Customer ID]) as value
FROM sales

UNION ALL

SELECT 
    'Unique Products' as metric,
    COUNT(DISTINCT [Product ID]) as value
FROM sales

UNION ALL

SELECT 
    'Average Order Value' as metric,
    ROUND(AVG(Sales), 2) as value
FROM sales;
