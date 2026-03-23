SELECT COUNT ("Order ID" ) AS total_orders, 
	   COUNT (DISTINCT "Customer ID") AS total_customers,
	   SUM("Profit") AS total_profit,
	   AVG("Sales") AS avg_sales
FROM superstore;

SELECT superstore."Customer Name" AS customers FROM superstore;
-- test queries: checking to see if my queries run and my dataset has been imported correctly


SELECT superstore."Region",
	SUM("Sales") AS total_sales,
	SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Region"
ORDER BY total_profit DESC;
-- Query 1: sales and profitability by region
-- Goal: identify what regions have the most profit alongside there total sales.
-- Insights: West and East have the highest sales and profits. 
-- Insights: Central has higher total sales compared to South but South has a higher total profit.

SELECT superstore."Category", superstore."Sub-Category",
	SUM("Profit") AS total_profit,
	ROUND(CAST(SUM("Profit")/SUM("Sales")*100 AS NUMERIC), 2) AS profit_margin_pct
FROM superstore
GROUP BY superstore."Category", superstore."Sub-Category"
ORDER BY total_profit DESC;
-- Query 2: profitabilty by category
-- Goal: identifying which product categories and sub-categories are most efficient at generating profit
-- insights: Office supplies has the highest profit margins despite not having the highest total profits

SELECT superstore."Product Name" AS products, superstore."Category" AS Category,
	SUM("Sales") AS total_sales,
	SUM("Profit") AS total_profits
FROM superstore
GROUP BY products, category
HAVING SUM("Profit") < 0
ORDER BY total_profits ASC;
-- QUERY 3: products that lose money
-- Goal: identify which products are losing money
-- Insights: Technology products occupy the highest losses

SELECT EXTRACT(YEAR FROM TO_DATE(superstore."Order Date", 'DD-MM-YYYY')) AS year,
	SUM("Sales") AS total_sales,
	SUM("Profit") AS total_profits
FROM superstore
GROUP BY year
ORDER BY year;
-- Query 4: sales trend by year
-- Goal: identify sales and profit patterns by year
--Insights: profits have increased each year significantly

SELECT superstore."Customer Name" AS customers, superstore."Segment" as segment,
	COUNT(DISTINCT superstore."Order ID") AS total_orders,
	SUM("Sales") AS total_sales,
	SUM("Profit") AS total_profits
FROM superstore
GROUP BY customers, segment
ORDER BY total_sales DESC
LIMIT 10;
-- Query 5: top 10 customers by revenue
-- Goal: idenitfy who the top spenders are and if profits are being made from them
-- Insights: the top spenders mostly come from individuals rather than businesses
-- Insights: the no.1 customers in terms of sales provides minus profits
-- Insights: top 3 customers have the highest sales numbers with some of the lower figures in total orders

SELECT 
    ROUND(CAST(
        (SELECT SUM(total_sales) FROM 
            (SELECT superstore."Customer Name" AS customers, SUM("Sales") AS total_sales
             FROM superstore
             GROUP BY customers
             ORDER BY total_sales DESC
             LIMIT 10) AS top10
        ) / SUM("Sales") * 100 AS NUMERIC), 2) AS top10_revenue_pct
FROM superstore;
-- Query 6: top 10 revenue % of total revenue
-- Goal: idenitfy how much revenue percentage the top 10 customers account for of the total revenue
-- Insights: the top 10 revenue percentage being 6.7% of sales, suggests a diversified customer base. with no significant reliance on individual customers

SELECT 
	CASE 
		WHEN superstore."Discount" = 0 THEN 'No Discount'
		WHEN superstore."Discount" <= 0.2 THEN 'Low (0-20%)'
		WHEN superstore."Discount" <= 0.4 THEN 'Medium (21-40%)'
		ELSE 'High (40%+)'
	END AS discount_tier,
	COUNT(*) AS num_orders,
	ROUND(CAST(AVG(superstore."Profit") AS NUMERIC), 2) AS avg_profit
FROM superstore
GROUP BY discount_tier
ORDER BY avg_profit DESC;
-- Query 7: discount tiers and impact on profit
-- Goal: Identify the number of discounted orders and the tier they fall in. As well as the impact each tier has on the average profit
-- Insights: the lower discounts and no dicsount orders have the highest average profits 
	