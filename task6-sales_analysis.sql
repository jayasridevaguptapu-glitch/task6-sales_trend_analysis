SELECT * FROM sales_financial LIMIT 10;
SELECT
    YEAR(`Order Date`) AS Year,
    MONTH(`Order Date`) AS Month,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    COUNT(DISTINCT `Order ID`) AS Order_Volume
FROM sales_financial
GROUP BY YEAR(`Order Date`), MONTH(`Order Date`)
ORDER BY Year, Month;
DESCRIBE sales_financial;
SELECT
    YEAR(`Order Date`) AS Year,
    MONTH(`Order Date`) AS Month,
    SUM(Sales) AS Total_Revenue,
    COUNT(DISTINCT `Order ID`) AS Order_Volume
FROM sales_financial
WHERE YEAR(`Order Date`) = 2017
GROUP BY YEAR(`Order Date`), MONTH(`Order Date`)
ORDER BY Year, Month;

