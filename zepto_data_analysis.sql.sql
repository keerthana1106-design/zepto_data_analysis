ALTER TABLE public.zepto ADD COLUMN product_name VARCHAR(255);

ALTER TABLE public.zepto ADD COLUMN product_name VARCHAR(255);
 
CREATE table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR (150) NOT NULL,
mrp NUMERIC (8,2),
discountpercent NUMERIC (5,2),
availablequantity INTEGER,
discountedsellingprice NUMERIC (8,2),
weightingms INTEGER,
outofstock BOOLEAN,
quantity INTEGER
);
--data exploration
--count of rows
SELECT COUNT (*) FROM zepto;
--sample data
SELECT * FROM zepto
LIMIT 10;
--null values
SELECT * FROM zepto
WHERE sku_id is NULL;

SELECT * FROM zepto
WHERE category is NULL;

SELECT * FROM zepto
WHERE mrp is NULL;

SELECT * FROM zepto
WHERE discountpercent is NULL;

SELECT * FROM zepto
WHERE availablequantity is NULL;

SELECT * FROM zepto
WHERE discountedsellingprice is NULL;

SELECT * FROM zepto
WHERE weightingms is NULL;

SELECT * FROM zepto
WHERE outofstock is NULL;

SELECT * FROM zepto
WHERE quantity is NULL;

SELECT * FROM zepto
WHERE product_name is NULL;

--different product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--products in stock vs out of stock
SELECT outofstock , COUNT (sku_id)
FROM zepto
GROUP by outofstock;

--product names that present mutliple times
SELECT product_name ,COUNT (sku_id) as "Number of skus"
FROM zepto
GROUP by product_name
HAVING count (sku_id) > 1
ORDER by COUNT (sku_id) DESC;

--data cleaning
--products with price=0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE from zepto 
WHERE mrp = 0;

--convert paise to rupees
UPDATE zepto
SET mrp = mrp / 100.0,
discountedsellingprice = discountedsellingprice / 100.0;

SELECT mrp,discountedsellingprice
FROM zepto;

ALTER table zepto 
RENAME column product_name to name;

--BUSINESS QUESTIONS
--Q1.Find the top 10 best value products based on the discounted_percent?
SELECT DISTINCT name,mrp,discountpercent
FROM zepto
ORDER by discountpercent DESC
LIMIT 10;

--Q2. What are the products with high mrp but out of stock?
SELECT DISTINCT name,mrp,outofstock
FROM zepto
WHERE outofstock = TRUE and mrp > 300
ORDER BY mrp DESC;

--Q3.Calculate estimated revenue for each category?
SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto
GROUP by category
ORDER by total_revenue;

--Q4.Find all products where mrp is greater than 500 and discount is less than 10%?
SELECT DISTINCT name,mrp, discountpercent
FROM zepto
WHERE mrp > 500 AND discountpercent < 10
ORDER by mrp DESC,discountpercent DESC;

--Q5.Identify the top 5 categories offering the highest average discount percentage?
SELECT category,
ROUND(AVG(discountpercent),2) as avg_discount
FROM zepto
GROUP by category
ORDER by avg_discount
LIMIT 10;

--Q6.Find the price per gram for products above 100 g and sort by best value?
SELECT DISTINCT name,
weightingms, discountedsellingprice,
ROUND (weightingms / discountedsellingprice,2) AS price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;

--Q7.Group the product into categories like,low,medium,bulk?

SELECT DISTINCT name, weightingms,
CASE WHEN weightingms < 1000
    THEN 'Low'
WHEN weightingms < 5000
    THEN 'Medium'
ELSE 'Bulk'
END AS weight_category
FROM zepto;

--Q8.What is the Total inventory weight per category?
SELECT category,
SUM (weightingms * availablequantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;
