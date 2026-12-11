CREATE TABLE IF NOT EXISTS my_analysis (
    order_id TEXT,
    order_date TEXT,
    ship_date TEXT,
    ship_mode TEXT,
    customer_name TEXT,
    segment TEXT,
    state TEXT,
    country TEXT,
    market TEXT,
    region TEXT,
    product_id TEXT,
    category TEXT,
    sub_category TEXT,
    product_name TEXT,
    sales INTEGER,
    quantity INTEGER,
    discount REAL,
    profit REAL,
    shipping_cost REAL,
    order_priority TEXT,
    year INTEGER
);

SELECT
    product_name, SUM(profit) AS total_profit
FROM my_analysis
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

SELECT
    customer_name, SUM(sales) AS sales_per_customer
FROM my_analysis
GROUP BY customer_name
ORDER BY sales_per_customer DESC
LIMIT 10;

SELECT
    region, SUM(sales) AS total_sales_by_region
FROM my_analysis
GROUP BY region
ORDER BY total_sales_by_region;

SELECT
    category, AVG(profit) AS average_profit_by_category
FROM my_analysis
GROUP BY category
ORDER BY average_profit_by_category;

SELECT
    category, SUM(discount) AS highest_discount
FROM my_analysis
GROUP BY category
ORDER BY highest_discount DESC
LIMIT 1;

SELECT
    order_id, profit AS negative_profits
FROM my_analysis
WHERE profit < 0
ORDER BY negative_profits ASC;

SELECT
    SUBSTR(order_date, 1, 7) AS month, SUM(sales) AS monthly_sales
FROM my_analysis
GROUP BY month
ORDER BY month ASC;

SELECT
    market, SUM(sales) AS market_revenue
FROM my_analysis
GROUP BY market
ORDER BY market_revenue DESC;

SELECT 
    sub_category, SUM(sales) AS sub_category_analysis
FROM my_analysis
GROUP BY sub_category
ORDER BY sub_category_analysis DESC
LIMIT 10;

SELECT
    ship_mode, COUNT(DISTINCT order_id) AS total_order, SUM(shipping_cost) AS total_shipping_cost, AVG(shipping_cost) AS average_shipping_cost
FROM my_analysis
GROUP BY ship_mode
ORDER BY total_order DESC;
