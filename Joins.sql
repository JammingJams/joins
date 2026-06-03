USE northwind;

-- 1. List the product id, product name, unit price and category name of all products.  
-- Order by category name and within that, by product name. 

-- SELECT 
-- 	p.ProductID, 
-- 	p.ProductName, 
-- 	p.UnitPrice,
--     c.CategoryName
-- FROM products p
-- JOIN categories c ON p.CategoryID = c.CategoryID
-- ORDER BY c.CategoryName ASC,  p.ProductName;
-- Very simple to use Join we need to create a variable name we could use AS if the variable contains whitespace
-- Then we combine the ID's because their the same

-- 2. List the product id, product name, unit price and supplier name of all products 
-- that cost more than $75.  Order by product name. 

-- SELECT
-- 	p.ProductID,
--     p.ProductName,
--     p.UnitPrice,
--     s.CompanyName
-- FROM products p
-- JOIN suppliers s ON s.SupplierID = p.SupplierID
-- WHERE p.UnitPrice > 75
-- ORDER BY p.ProductName;

-- 3. List the product id, product name, unit price, category name, and supplier name 
-- of every product.  Order by product name. 

-- SELECT
--  	p.ProductID,
--     p.ProductName,
--     p.UnitPrice,
--     c.CategoryName,
--     s.CompanyName
-- FROM products p
-- JOIN suppliers s ON s.SupplierID = p.SupplierID
-- JOIN categories c ON p.CategoryID = c.CategoryID
-- ORDER BY p.ProductName;

-- 4. What is the product name(s) and categories of the most expensive products?  
-- HINT:  Find the max price in a subquery and then use that in your more complex 
-- query that joins products with categories. 

-- SELECT p.ProductName, c.CategoryName FROM products p JOIN categories c ON c.CategoryID = p.CategoryID 
-- WHERE p.UnitPrice = (SELECT MAX(UnitPrice) FROM products WHERE p.CategoryID = CategoryID);

-- This one was really tricky in order to sort by MAX price we need to first retrieve the MAX price
-- After that we have a CategoryID check to make sure we're comparing the same ID

-- SELECT MAX(UnitPrice) FROM products;

-- 5. List the order id, ship name, ship address, and shipping company name of every 
-- order that shipped to Germany. 

-- SELECT 
-- 	o.OrderID, 
-- 	o.ShipName, 
-- 	o.ShipAddress, 
-- 	s.CompanyName 
-- FROM orders o 
-- JOIN shippers s ON s.ShipperID = o.ShipVia
-- WHERE o.ShipCountry = 'Germany';

-- 6. List the order id, order date, ship name, ship address of all orders that ordered 
-- "Sasquatch Ale"?

-- SELECT 
-- o.OrderID, 
-- o.OrderDate,
-- o.ShipName, 
-- o.ShipAddress
-- FROM orders o 
-- JOIN `order details` od ON od.OrderID = o.OrderID
-- JOIN products p ON p.ProductID = od.ProductID
-- WHERE p.ProductName = "Sasquatch Ale";

-- This one was suprising simple all I had to do was do a chain JOIN
