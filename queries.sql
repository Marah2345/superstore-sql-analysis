-- big picture: how many orders and customers, plus total sales and profit
SELECT COUNT(DISTINCT order_id) AS total_orders,
       COUNT(DISTINCT customer_name) AS total_customers,
       ROUND(SUM(sales),0) AS total_sales,
       ROUND(SUM(profit),0) AS total_profit
FROM superstore_sales;

-- which category actually makes money? checking the margin too
SELECT product_category,
       ROUND(SUM(sales),0) AS total_sales,
       ROUND(SUM(profit),0) AS total_profit,
       ROUND(SUM(profit)*100.0/SUM(sales),1) AS profit_margin_pct
FROM superstore_sales
GROUP BY product_category
ORDER BY total_profit DESC;

-- top 10 best selling products
SELECT product_name, ROUND(SUM(sales),0) AS total_sales
FROM superstore_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- sales and profit for each region
SELECT region, ROUND(SUM(sales),0) AS total_sales, ROUND(SUM(profit),0) AS total_profit
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;

-- how sales and profit changed year by year
SELECT strftime('%Y', order_date) AS year,
       ROUND(SUM(sales),0) AS total_sales,
       ROUND(SUM(profit),0) AS total_profit
FROM superstore_sales
GROUP BY year
ORDER BY year;

-- monthly sales in 2012, just to see the pattern
SELECT strftime('%m', order_date) AS month, ROUND(SUM(sales),0) AS total_sales
FROM superstore_sales
WHERE strftime('%Y', order_date) = '2012'
GROUP BY month
ORDER BY month;

-- top 10 customers by profit
SELECT customer_name, ROUND(SUM(profit),0) AS total_profit
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

-- products that lose money, worst first
SELECT product_name, ROUND(SUM(profit),0) AS total_profit
FROM superstore_sales
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit
LIMIT 10;

-- do bigger discounts hurt profit? split them into 3 groups
SELECT CASE WHEN discount = 0 THEN '0%'
            WHEN discount <= 0.05 THEN '1-5%'
            ELSE '6%+' END AS discount_band,
       COUNT(*) AS orders,
       ROUND(AVG(profit),1) AS avg_profit
FROM superstore_sales
GROUP BY discount_band
ORDER BY discount_band;

-- average order value for each customer segment
SELECT customer_segment, ROUND(AVG(sales),1) AS avg_order_value, COUNT(*) AS orders
FROM superstore_sales
GROUP BY customer_segment
ORDER BY avg_order_value DESC;

-- shipping cost and profit for each ship mode
SELECT ship_mode, ROUND(AVG(shipping_cost),1) AS avg_shipping_cost,
       ROUND(SUM(profit),0) AS total_profit
FROM superstore_sales
GROUP BY ship_mode
ORDER BY total_profit;

-- best selling product inside each category (window function)
SELECT product_category, product_name, total_sales
FROM (
  SELECT product_category, product_name, ROUND(SUM(sales),0) AS total_sales,
         ROW_NUMBER() OVER (PARTITION BY product_category ORDER BY SUM(sales) DESC) AS rn
  FROM superstore_sales
  GROUP BY product_category, product_name
)
WHERE rn = 1;
