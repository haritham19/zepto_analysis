select * FROM zepto;
--category count
SELECT DISTINCT category from zepto;
--products in stock vs out of stock
SELECT outOfStock,count(category)
FROM zepto
Group by outOfStock;
--DATA cleaning
--products with price 0
SELECT * FROM zepto
WHERE mrp=0 or discountedSellingPrice=0;

DELETE FROM zepto 
WHERE mrp=0;
--changing mrp paise into Rupees--
UPDATE zepto
SET mrp=mrp/100.0,
discountedSellingPrice=discountedSellingPrice/100.0;
go
---Business questions or sql queries
--1)What are the products with High MRP but out of stock
SELECT DISTINCT name,mrp
FROM zepto
WHERE outOfStock=1 AND mrp > 300
ORDER BY mrp desc
--2)Estimated revenue for each category
SELECT DISTINCT category,sum(discountedSellingPrice* availableQuantity) AS estimated_revenue
FROM zepto
GROUP BY Category
ORDER BY estimated_revenue;
--3)Find all the products where mrp is greater than 500 and discout is less than 10%--
SELECT DISTINCT name,mrp,discountPercent FROM zepto
WHERE mrp >500 and discountPercent < 10
ORDER BY mrp DESC,discountPercent DESC;
--4)identify the top 5 catrgories offering the highest average discount percentage--
SELECT TOP 5
category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY Category
ORDER BY avg_discount DESC
--5)Find the price per gram for products above 100g and sort by best value--
SELECT DISTINCT name,weightInGms,discountedSellingPrice,
Round(discountedSellingprice/weightInGms,2)As price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram desc;
--6)Group the products into catregories like low,medium,high
SELECT DISTINCT name,weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
     WHEN weightInGms < 5000 THEN 'Medium'
     ELSE 'Bulk'
     END AS weight_category
FROM zepto
--7)What is total inventory weight per category--
SELECT category,
SUM(CAST(weightInGms AS BIGINT) * availableQuantity) AS total_weight
FROM zepto
GROUP BY Category
ORDER BY total_weight

