1.Total Sales, Profit & Orders, Quantity
SELECT 
	SUM(sales) as Total_Sales,
	SUM(profit) as total_profit,
	Count(DISTINCT order_id) AS total_orders,
	SUM(quantity) AS total_quantity
FROM sales;

2. Sales by Region
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

3. Sales by Category
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

4. Top 10 Products by Sales
SELECT
    product_name,
    SUM(sales) AS total_sales
FROM sales
GROUP BY product_name
ORDER BY total_sales DESC LIMIT 10;

5. Top 10 Customers
SELECT
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC LIMIT 10;

6. Monthly Sales Trend
SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(sales) AS total_sales
FROM sales
GROUP BY month
ORDER BY month;

7. Yearly Sales Trend
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(sales) AS total_sales
FROM sales
GROUP BY year
ORDER BY year;

8. Profit Margin by Category
SELECT
    category,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin
FROM sales
GROUP BY category;

9. Average Order Value
SELECT
ROUND(SUM(sales)/COUNT(DISTINCT order_id),2) AS avg_order_value
FROM sales;

10. Top 5 States
SELECT
    state,
    SUM(sales) AS total_sales
FROM sales
GROUP BY state
ORDER BY total_sales DESC LIMIT 5;

11. Bottom 5 Products
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM sales
GROUP BY product_name
ORDER BY total_profit LIMIT 5;

12. Running Total Sales (Window Function)
SELECT
    order_date,
    sales,
    SUM(sales) OVER(ORDER BY order_date) AS running_total
FROM sales;

13. Rank Customers by Sales
SELECT
    customer_name,
    SUM(sales) AS total_sales,
    RANK() OVER(ORDER BY SUM(sales) DESC) AS customer_rank
FROM sales
GROUP BY customer_name;

14. Cumulative Sales by Month
WITH monthly_sales AS
(
SELECT
DATE_TRUNC('month',order_date) AS month,
SUM(sales) AS total_sales
FROM sales
GROUP BY month
)
SELECT
month,
total_sales,
SUM(total_sales) OVER(ORDER BY month) AS cumulative_sales
FROM monthly_sales;

15. Sales by Segment
SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY segment
ORDER BY total_sales DESC;

16. Discount Impact
SELECT
CASE
WHEN discount=0 THEN 'No Discount'
WHEN discount<=0.2 THEN 'Low'
WHEN discount<=0.5 THEN 'Medium'
ELSE 'High'
END AS discount_level,
SUM(sales) AS total_sales,
SUM(profit) AS total_profit
FROM sales
GROUP BY discount_level;

17. Top 3 Products in Each Category (Window Function)
WITH product_sales AS
(
SELECT
category,
product_name,
SUM(sales) AS total_sales,
ROW_NUMBER() OVER(PARTITION BY category ORDER BY SUM(sales) DESC) AS rn
FROM sales
GROUP BY category,product_name
)
SELECT *
FROM product_sales
WHERE rn<=3;

18. Repeat Customers
SELECT
customer_name,
COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY customer_name
HAVING COUNT(DISTINCT order_id)>1
ORDER BY total_orders DESC;

19. Highest Profit Month
SELECT
DATE_TRUNC('month',order_date) AS month,
SUM(profit) AS total_profit
FROM sales
GROUP BY month
ORDER BY total_profit DESC LIMIT 1;

20. Dashboard KPI Query
SELECT
SUM(sales) AS total_sales,
SUM(profit) AS total_profit,
COUNT(DISTINCT order_id) AS total_orders,
COUNT(DISTINCT customer_id) AS total_customers,
ROUND(AVG(discount),2) AS avg_discount,
ROUND(SUM(sales)/COUNT(DISTINCT order_id),2) AS avg_order_value
FROM sales;


