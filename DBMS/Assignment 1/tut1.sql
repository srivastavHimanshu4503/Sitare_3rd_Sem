Create Database If Not Exists sitare;
Use sitare;

Drop Table Sales;
Drop Table Products;

-- 3. CREATE another table named “Products”
CREATE TABLE If Not Exists Products(
  Product_id INT PRIMARY KEY,
  Product_name VARCHAR(100),
  Category VARCHAR(50),
  Unit_price DECIMAL(10,2)
);

-- 1. Create a table “Sales” with following details:
CREATE TABLE If Not Exists Sales (
  Sale_id INTEGER PRIMARY KEY,
  Product_id INTEGER,
  Quantity_sold INTEGER NOT NULL,
  Sale_date DATE NOT NULL,
  Total_price DECIMAL(10,2),
  FOREIGN KEY (Product_id) REFERENCES Products(Product_id)
);

-- 4. Insert sample data into Products table
Insert Into Products Values 
(201, 'Boat Airdop', 'Electronics', 50.00),
(202, 'Zebronics Mouse', 'Electronics', 10.00),
(203, 'Dell Inspiron 15', 'Electronics', 4500.00),
(204, 'Duke Caller T-shirt', 'Fashion', 150.00),
(205, 'Puma Gym Lowers', 'Fashion', 250.00);

--  2. Insert sample data into Sales table
Insert Into Sales Values
(101, 201, 5, '2025-01-02', 250.00),
(102, 202, 3, '2025-05-12', 30.00),
(103, 203, 1, '2025-04-22', 4500.00),
(104, 204, 2, '2025-03-29', 300.00),
(105, 205, 2, '2025-02-14', 500.00);

-- 5. Retrieve all columns from the Sales table.
Select * From Sales;

-- 6. Retrieve the product_name and unit_price from the Products table.
Select Product_name, Unit_price From Products;

-- 7. Retrieve the sale_id and sale_date from the Sales table.
Select Sale_id, Sale_date From Sales;



-- 8. Filtre the Sales table to show only sales with a Total_price greater than $100.
Select *
From Sales
Where Total_price > 100;

-- 9. Filter the Products table to show only products in the 'Electronics' category.
Select *
From Products
Where Category = 'Electronics';

-- 10. Retrieve the Sale_id and Total_price from the Sales table for sales made on January 2, 2025.
Select Sale_id, Total_price
From Sales
Where Sale_date = '2025-01-02';

-- 11. Retrieve the Product_id and Product_name from the Products table for products with a Unit_price greater than $100. 
Select Product_id, Product_name
From Products
Where Unit_price > 100;

-- 12. Calculate the total revenue generated from all sales in the Sales table.
Select SUM(Total_price) As Total_revenue From Sales;

-- 13. Calculate the average unit_price of products in the Products table.
Select AVG(Unit_price) As Avg_unit_price From Products;

-- 14. Calculate the total quantity_sold from the Sales table.
Select SUM(Quantity_sold) As Total_quantity_sold From Sales;

-- 15. Count Sales Per Day from the Sales table.
Select Sale_date, count(*) From Sales
Group By Sale_date;

-- 16. Retrieve Product_name and Unit_price from the Products table with the Highest Unit Price.
Select Product_name, Unit_price
From Products
Where Unit_price in (Select MAX(Unit_price) From Products);

-- 17. Retrieve the Sale_id, Product_id and Total_price from the Sales table for sales with a quantity_sold greater than 4.
Select Sale_id, Product_id, Total_price
From Sales
Where Quantity_sold > 4;



-- 18. Retrieve the Product_name and Unit_price from the Products table, ordering the results Unit_price in descending order;
Select Product_name, Unit_price
From Products
Order By Unit_price DESC;

-- 19. Retrieve the total_price of all sales, rounding the values to two decimal places.
Select ROUND(Total_price, 2) As Total_price_two_decimal_places From Sales;

-- 20. Calculate the average Total_price of sales in the Sales table. 
Select AVG(Total_price) As Avg_total_price From Sales;

-- 21. Retrieve the Product_name and Unit_price from the Products table, filtering the Unit_price to show only values between $20 and $600.
Select Product_name, Unit_price
From Products
Where Unit_price Between 20 And 600;

-- 22. Retrieve the Product_name and Category from the Products table, ordering the results by ategory in ascending order.
Select Product_name, Category
From Products
Order By Category ASC;