--data exploration

--count of rows
SELECT count(*) from zepto_v2;

--sample data
SELECT * from zepto_v2 limit 10;

--checking null values
SELECT * FROM zepto_v2 where name IS null or Category IS null
or mrp is null OR discountPercent is null
or discountedSellingPrice is null
or weightInGms IS null
or availableQuantity is null
or outOfStock is null;

--distinct categories
SELECT DISTINCT(Category) FROM zepto_v2
ORDER BY Category;

--product in stock vs out of stock
SELECT outOfStock, count(*) from zepto_v2 
GROUP BY outOfStock;

--products names present multiple times
SELECT name, COUNT(*) as "Number of SKUs" 
from zepto_v2 
GROUP BY name 
HAVING COUNT(*) > 1 
ORDER BY COUNT(*) DESC;

--data cleaning

--products with price = 0
SELECT * FROM zepto_v2
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto_v2
WHERE mrp = 0 ;

--covert paisa to rupees
UPDATE zepto_v2
SET mrp = mrp / 100,
discountedSellingPrice = discountedSellingPrice / 100;

-- Q1. Find the top 10 best-value products based on the discount percentage
SELECT DISTINCT name,mrp, discountPercent
FROM zepto_v2
ORDER BY discountPercent DESC
LIMIT 10;
--Q2.What are the Products with High MRP but Out of Stock
SELECT name, mrp, outOfStock
FROM zepto_v2
WHERE outOfStock = 'True' AND mrp > 300
ORDER BY mrp DESC;
--Q3.Calculate Estimated Revenue for each category
SELECT Category, SUM(discountedSellingPrice * availableQuantity) as Revenue
FROM zepto_v2
GROUP BY Category
ORDER BY Revenue DESC;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT name, mrp, discountPercent
FROM zepto_v2
WHERE mrp > 500 AND discountPercent < 10;
-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT Category, AVG(discountPercent) as Avg_Discount
FROM zepto_v2
GROUP BY Category
ORDER BY Avg_Discount DESC
LIMIT 5;
-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
discountedSellingPrice / weightInGms as price_per_gram
FROM zepto_v2
WHERE weightInGms > 100
ORDER BY price_per_gram DESC;
--Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
    ELSE 'Bulk'
    END as product_category
FROM zepto_v2;
--Q8.What is the Total Inventory Weight Per Category 
SELECT Category, SUM(weightInGms * availableQuantity) as Total_Inventory_Weight
FROM zepto_v2
GROUP BY Category;