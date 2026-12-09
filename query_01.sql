-- 1. How many suppliers are there?
SELECT COUNT(SupplierID)
FROM Suppliers;

-- 2. What is the sum of all employees' salaries?
SELECT SUM(Salary)
FROM Employees;

-- 3. What is the price of the cheapest item that Northwind sells?
SELECT MIN(UnitPrice)
FROM Products;

-- 4. What is the average price of items that Northwind sells?
SELECT AVG(UnitPrice)
FROM Products;

-- 5. What is the price of the most expensive item that Northwind sells?
SELECT MAX(UnitPrice)
FROM Products;

-- 6. Show each supplier's ID and the number of products they supply.
SELECT SupplierID, COUNT(*) AS product_count
FROM Products
GROUP BY SupplierID;

-- 7. Show each category's ID and the average price of its products.
SELECT CategoryID, AVG(UnitPrice)
FROM  Products
GROUP BY CategoryID;

-- 8. Show suppliers that supply at least 5 products.
SELECT SupplierID, COUNT(*) AS product_count
FROM Products
GROUP BY SupplierID
HAVING COUNT(*) >= 5;

-- 9. Show product IDs, names, and inventory values.
-- Sort by inventory value descending, then by product name.
SELECT ProductID,
       ProductName,
       UnitPrice * UnitsInStock AS inventory_value
FROM Products
ORDER BY inventory_value DESC, ProductName ASC;