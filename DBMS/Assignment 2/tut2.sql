Use sitare;

-- 1. Calculate the total revenue generated from sales of products
-- in the 'Electronics' category.
Select SUM(Total_price) As Total_Revenue 
From Sales Join Products On Sales.Product_id = Products.Product_id 
Where Products.Category = 'Electronics';

-- 2. Calculate the total quantity_sold of products in the 'Electronics' category.
Select Sum(Quantity_sold)
From Sales Join Products On Sales.Product_id = Products.Product_id
Where Products.Category = 'Electronics';

-- 3. Retrieve the product_name and total_price from the Sales table, calculating the total_price as quantity_sold multiplied by unit_price.
Select P.Product_name, (P.Unit_price*S.Quantity_sold) As Calculated_total_price
From Sales S Join Products P On S.Product_id = P.Product_id;

-- 4. Identify the Most Frequently Sold Product from Sales table.
SELECT P.Product_name, SUM(S.Quantity_sold) AS total_quantity
FROM Sales S
JOIN Products P ON S.Product_id = P.Product_id
GROUP BY P.Product_name
ORDER BY total_quantity DESC
LIMIT 1;

-- 5. Find the Products Not Sold from Products table.
Select * From Products
Where Product_id Not In (Select Product_id From Sales);

-- 6. Calculate the total revenue generated from sales for each product category.
Select P.Category, SUM(S.Total_Price) As Total_revenue
From Sales S join Products P On S.Product_id = P.Product_id
Group By P.Category;

-- 7. Find the product category with the highest average unit price.
Select Category, AVG(Unit_price) As Highest_avg_price 
From Products
Group By Category
Order By Highest_avg_price Desc
Limit 1;

-- 8. Identify products with total sales exceeding 30.
SELECT P.Product_name, SUM(S.Quantity_sold) AS total_sold
FROM Products P JOIN Sales S ON P.Product_id = S.Product_id
GROUP BY P.Product_name
HAVING SUM(S.Quantity_sold) > 30;

-- 9. Count the number of sales made in each month.
SELECT 
    MONTH(S.Sale_date) AS sale_month, 
    COUNT(*) AS sales_count
FROM Sales S
GROUP BY MONTH(S.Sale_date)
ORDER BY sale_month;

-- 10.Retrieve Sales Details for Products with 'Smart' in Their Name.
SELECT S.Sale_id, S.Product_id, P.Product_name, 
       S.Quantity_sold, S.Sale_date, S.Total_price
FROM Sales S
JOIN Products P ON S.Product_id = P.Product_id
WHERE P.Product_name LIKE '%Smart%';

-- 11.Determine the average quantity sold for products with a unit price greater than $100.
Select P.Product_name, AVG(S.Quantity_sold) As Avg_Qty_Sold
From Products P Join Sales S On P.Product_id = S.Product_id
Where P.Unit_price > 100
Group By P.Product_name;

-- 12.Retrieve the product name and total sales revenue for each product.
Select P.Product_name, SUM(S.Quantity_sold*P.Unit_price) As Total_Sales
From Sales S Join Products P ON S.Product_id = P.Product_id
Group By P.Product_name;

-- 13.List all sales along with the corresponding product names.
Select P.Product_name, S.*
From Products P Join Sales S On S.Product_id = P.Product_id;

-- 14. Retrieve the product name and total sales revenue for each product.
Select P.Product_name, SUM(S.Quantity_sold*P.Unit_price) As Total_Sales
From Sales S Join Products P ON S.Product_id = P.Product_id
Group By P.Product_name;

-- 15. Categorize sales as "High", "Medium", or "Low" based on total price
-- (e.g., > $200 is High, $100-$200 is Medium, < $100 is Low).
SELECT S.Sale_id, P.Product_name, S.Total_price,
       CASE 
            WHEN S.Total_price > 200 THEN 'High'
            WHEN S.Total_price BETWEEN 100 AND 200 THEN 'Medium'
            ELSE 'Low'
       END AS Sale_Category
FROM Sales S
JOIN Products P ON S.Product_id = P.Product_id;

-- 16.Identify sales where the quantity sold is greater than the average quantity sold.
Select * From Sales
Where Quantity_sold > (Select AVG(Quantity_sold) From Sales);

-- 17.Calculate the number of days between the current date and the sale datefor each sale.
SELECT S.Sale_id, P.Product_name, S.Sale_date,
       DATEDIFF(CURDATE(), S.Sale_date) AS days_difference
FROM Sales S
JOIN Products P ON S.Product_id = P.Product_id;

-- 18.Identify sales made during weekdays versus weekends.
SELECT S.Sale_id, P.Product_name, S.Sale_date,
       CASE 
            WHEN DAYOFWEEK(S.Sale_date) IN (1, 7) THEN 'Weekend'
            ELSE 'Weekday'
       END AS Day_Type
FROM Sales S
JOIN Products P ON S.Product_id = P.Product_id;
