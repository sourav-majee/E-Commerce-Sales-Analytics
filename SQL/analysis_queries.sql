-- Total Sales

SELECT 
SUM(revenue)
FROM sales;



-- Total Orders

SELECT
COUNT(DISTINCT invoice_no)
FROM sales;



-- Monthly Revenue Trend

SELECT
DATE_TRUNC('month',invoice_date),
SUM(revenue)

FROM sales

GROUP BY 1

ORDER BY 1;



-- Top Products

SELECT
description,
SUM(revenue)

FROM sales

GROUP BY description

ORDER BY SUM(revenue) DESC

LIMIT 10;



-- Country Sales

SELECT
country,
SUM(revenue)

FROM sales

GROUP BY country

ORDER BY SUM(revenue) DESC;