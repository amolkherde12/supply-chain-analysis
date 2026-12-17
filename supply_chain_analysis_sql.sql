create database supply_chain_analysis;
show tables;


select * from Supplier_Performance;
select * from supply_chain_data;
select count(*)from Supplier_Performance;
select count(*) from supply_chain_data;
-- column names contain spaces, i use backticks in SQL
SELECT DISTINCT
    `Product type`
FROM
    supply_chain_data;
select distinct `Customer demographics`from supply_chain_data;
select distinct location from supply_chain_data;

DESCRIBE supply_chain_data;



select * from Supplier_Performance;
select * from supply_chain_data;
SELECT
    `Product type`,
    `SKU`,
    `Revenue generated`,
    `Supplier name`
FROM supply_chain_data
LIMIT 10;
-- Total records
SELECT COUNT(*) AS total_records
FROM supply_chain_data;
-- there are 100 records in above query output

------------------------------------------------------------


SELECT
    `Product type`,
    COUNT(*) AS total_products
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_products DESC;

-- This tells us how many products belong to each category. there are 3 categories 
--  skincare 40
-- hairecare 34 
-- cosmetics 26
----------------------------------------------------------------------

-- Task 3: Check inspection results

SELECT
    `Inspection results`,
    COUNT(*) AS total_records
FROM supply_chain_data
GROUP BY `Inspection results`;



-- Inspection Result 
-- Pending 41, Fail 36, Pass 23
---------------------------------------------

SELECT
    `Supplier name`,
    COUNT(*) AS total_products
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_products DESC;

-- Data Quality Analysis

-- checking Duplicate SKUs

SELECT
    SKU,
    COUNT(*) AS duplicate_count
FROM supply_chain_data
GROUP BY SKU
HAVING COUNT(*) > 1;

-----------------------------------------

-- checking misssing or NUll Values in important column

SELECT
    COUNT(*) AS total_records,
    SUM(`Price` IS NULL) AS missing_price,
    SUM(`Revenue generated` IS NULL) AS missing_revenue,
    SUM(`Supplier name` IS NULL) AS missing_supplier,
    SUM(`Defect rates` IS NULL) AS missing_defect_rate
FROM supply_chain_data;


---------------------------------------------

-- checking unusual negative values

SELECT *
FROM supply_chain_data
WHERE `Price` < 0
   OR `Revenue generated` < 0
   OR `Defect rates` < 0
   OR `Stock levels` < 0;
   
   
   --------------------------------------------

-- Business Analysis

-- Product Performance
-- 1 Product category revenue analysis

SELECT
    `Product type`,
    COUNT(*) AS total_products,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Revenue generated`), 2) AS average_revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_revenue DESC;

--------------------------------------------------

-- top 10 product by revenue 

SELECT
    SKU,
    `Product type`,
    ROUND(`Revenue generated`, 2) AS revenue
FROM supply_chain_data
ORDER BY `Revenue generated` DESC
LIMIT 10;
/*
The top 10 revenue-generating products show that SKU51 from the Haircare 
category achieved the highest revenue of 9,866.47. Skincare dominates the 
top 10 list with five products, followed by Haircare with three and Cosmetics
 with two. This indicates strong revenue contribution from skincare products.
*/


-- Supplier revenue analysis 
-- investigating which supplier contributed the most revenue


SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 2) AS average_defect_rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(AVG(`Defect rates`), 2) AS average_defect_rate
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;

/*
– Inventory analysis
Now to investigate stock levels and product availability.
*/

SELECT
    `Product type`,
    COUNT(*) AS total_products,
    ROUND(AVG(`Stock levels`), 2) AS average_stock,
    SUM(`Stock levels`) AS total_stock,
    ROUND(AVG(`Availability`), 2) AS average_availability
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_stock DESC;



SELECT
    SKU,
    `Product type`,
    `Stock levels`,
    `Number of products sold`,
    `Availability`
FROM supply_chain_data
ORDER BY `Stock levels` ASC
LIMIT 10;


/*

Important business insights
Insight 1 – Zero inventory

SKU68 has zero stock but has sold 163 products. This is a potential stockout concern.

Insight 2 – High sales with low stock
- SKU47: Stock 4, products sold 910.
- SKU4: Stock 5, products sold 871.
- SKU33: Stock 4, products sold 616.
These products deserve immediate inventory review.

Insight 3 – Haircare inventory concern

Four of the ten lowest-stock products belong to Haircare.

Insight 4 – Inventory planning opportunity

The company should review replenishment requirements for products with low stock and high sales.

Remember: These are potential risks, not confirmed stockouts over time,
 because our dataset does not provide historical inventory movements.

Inventory analysis identified several products with critically low stock levels.
 SKU68 has zero available stock despite recording 163 products sold. SKU47 and SKU4
 also show high sales volumes with only four and five units of stock, respectively.
 These findings suggest a need for better inventory monitoring and replenishment planning.
 
 */
 
 --------------------------------------------------------------------
 /*
 Lead Time Analysis
Now let's investigate how long suppliers and manufacturing processes take.

*/

SELECT
    `Product type`,
    ROUND(AVG(`Lead times`), 2) AS average_supplier_lead_time,
    ROUND(AVG(`Lead time`), 2) AS average_lead_time,
    ROUND(AVG(`Manufacturing lead time`), 2) AS average_manufacturing_lead_time
FROM supply_chain_data
GROUP BY `Product type`;


/*

Business recommendation
The company should investigate delays in Haircare manufacturing and review supplier planning for Skincare products.
 Improving these processes may help reduce overall supply chain delays.
 */
 -----------------------------------------------------------------------------------------
 
 /*
 Shipping and logistics analysis
Now we'll investigate shipping costs and transportation performance.
Task 1: Shipping carrier analysis

*/

SELECT
    `Shipping carriers`,
    COUNT(*) AS total_shipments,
    ROUND(AVG(`Shipping times`), 2) AS average_shipping_time,
    ROUND(AVG(`Shipping costs`), 2) AS average_shipping_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost
FROM supply_chain_data
GROUP BY `Shipping carriers`
ORDER BY total_shipping_cost DESC;

/*

Task 2: Transportation mode analysis

*/


SELECT
    `Transportation modes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS average_shipping_time,
    ROUND(AVG(`Shipping costs`), 2) AS average_shipping_cost
FROM supply_chain_data
GROUP BY `Transportation modes`
ORDER BY average_shipping_cost DESC;
 
 
/*Manufacturing Analysis
Now let's investigate production volumes, manufacturing costs and product defects.
Task 1: Manufacturing cost by product category
*/

SELECT
    `Product type`,
    COUNT(*) AS total_products,
    ROUND(AVG(`Production volumes`), 2) AS average_production,
    ROUND(AVG(`Manufacturing costs`), 2) AS average_manufacturing_cost,
    ROUND(SUM(`Manufacturing costs`), 2) AS total_manufacturing_cost
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY total_manufacturing_cost DESC; 

-- Defect rate analysis
SELECT
    `Product type`,
    ROUND(AVG(`Defect rates`), 2) AS average_defect_rate,
    ROUND(MAX(`Defect rates`), 2) AS highest_defect_rate,
    ROUND(MIN(`Defect rates`), 2) AS lowest_defect_rate
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY average_defect_rate DESC;

-- Route Analysis

SELECT
    `Routes`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Costs`), 2) AS avg_total_cost
FROM supply_chain_data
GROUP BY `Routes`
ORDER BY avg_total_cost DESC;

/*
Overall Supply Chain Cost Analysis
Now to calculate the overall manufacturing, shipping, and other cost figures.
*/

SELECT
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(SUM(`Manufacturing costs`), 2) AS total_manufacturing_cost,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost,
    ROUND(SUM(`Costs`), 2) AS total_costs,
    ROUND(AVG(`Costs`), 2) AS avg_costs
FROM supply_chain_data;

 
 

