CREATE TABLE Zepto_product(
	sr_id SERIAL PRIMARY KEY,
	category VARCHAR(100),
	name VARCHAR(200) NOT NULL,
	mrp NUMERIC(8,2),
	discountPercent NUMERIC(5,2),
	availableQuantity INT,
	discountedSellingPrice NUMERIC(8,2),
	weightInGms INT,
	outOfStock BOOLEAN,
	quantity INT
);

--View Table
SELECT * FROM Zepto_product;

--Total product
SELECT COUNT(*) AS Total_product
FROM Zepto_product;

--Check null value
SELECT * FROM Zepto_product
WHERE category IS NULL
OR name IS NULL;

--Check price=0
SELECT * FROM Zepto_product
WHERE mrp = 0 OR discountedSellingPrice = 0;

--delete price = 0
DELETE FROM Zepto_product
WHERE mrp = 0;

--find product category
SELECT DISTINCT category 
FROM Zepto_product
ORDER BY category ;

--Total product per category
SELECT category , COUNT(*) AS Total_product
FROM Zepto_product
GROUP BY category
ORDER BY Total_product DESC;

--convert paise to rupee
UPDATE Zepto_product
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0 ;

SELECT mrp, discountedSellingPrice FROM Zepto_product;

--In stock vs out off stock
SELECT outOfStock, COUNT(sr_id) AS stock_idea 
FROM Zepto_product
GROUP BY outOfStock;

--0ut of stock with name
SELECT  name, COUNT(*) AS outOf_stockProduct
FROM Zepto_product
WHERE outOfStock = TRUE
GROUP BY name
ORDER BY outOf_stockProduct DESC;

--Revenue for each category
SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM Zepto_product
GROUP BY category
ORDER BY total_revenue;

--product name present multiple time
SELECT name, COUNT(sr_id)  AS Multi_name
FROM Zepto_product
GROUP BY name
HAVING COUNT(sr_id) > 1
ORDER BY COUNT(sr_id) DESC;

--product with high mrp but out of stock
SELECT DISTINCT name, mrp FROM Zepto_product
WHERE outOfStock = TRUE AND mrp >400
order by mrp DESC;

--Top expensive product
SELECT name,mrp FROM Zepto_product
ORDER BY mrp DESC
LIMIT 10;

--Chepest product
SELECT name, discountedSellingPrice 
FROM Zepto_product
ORDER BY discountedSellingPrice ASC
LIMIT 10;

--Highest discount product
SELECT name, discountPercent FROM Zepto_product
ORDER BY discountPercent DESC
LIMIT 10;

--product with more than 50% discount
SELECT name, discountPercent FROM Zepto_product
WHERE discountPercent >50;

--AVG discount per category
SELECT category , ROUND(AVG(discountPercent),2) AS avg_discount
FROM Zepto_product
GROUP BY category
ORDER BY avg_discount DESC;








