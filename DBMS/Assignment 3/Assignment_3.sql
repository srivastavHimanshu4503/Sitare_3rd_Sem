-- ------------------------------------------------------------------
-- Initial Schema Setup for Products and Sales
-- ------------------------------------------------------------------
Use Sitare;

-- Add a high-value sale for the nested view example
INSERT INTO Sales (Sale_id, Product_id, Quantity_sold, Sale_date, Total_price) VALUES
(106, 203, 12, '2025-04-22', 54000.00);

-- ------------------------------------------------------------------
-- Q5. Views
-- ------------------------------------------------------------------

-- Q5.1. Simple View
CREATE OR REPLACE VIEW Product_Sales_View AS
SELECT p.Product_name, p.Category, s.Quantity_sold, s.Total_price
FROM Sales s JOIN Products p ON s.Product_id = p.Product_id;

-- Query the view
SELECT * FROM Product_Sales_View WHERE Category = 'Electronics';


-- Q5.2. Aggregated View
CREATE OR REPLACE VIEW Category_Sales_Summary AS
SELECT p.Category, SUM(s.Total_price) AS total_revenue
FROM Sales s JOIN Products p ON s.Product_id = p.Product_id
GROUP BY p.Category;

-- Query to find the highest revenue category
SELECT Category, total_revenue FROM Category_Sales_Summary
ORDER BY total_revenue DESC LIMIT 1;

-- Q5.3. Nested View
CREATE OR REPLACE VIEW Daily_Sales_Total AS
SELECT Sale_date, SUM(Total_price) AS daily_total
FROM Sales
GROUP BY Sale_date;

CREATE OR REPLACE VIEW High_Sales_Days AS
SELECT Sale_date, daily_total FROM Daily_Sales_Total
WHERE daily_total > 50000;

-- Query the final view
SELECT * FROM High_Sales_Days;


-- Q5.4. Security View (Column Restriction)
CREATE OR REPLACE VIEW Product_List_View AS
SELECT Product_id, Product_name, Category
FROM Products;

-- Query the view
SELECT * FROM Product_List_View;


-- Q5.5. Materialized View Simulation
CREATE TABLE IF NOT EXISTS Monthly_Category_Sales (
    Sale_Year_Month VARCHAR(7),
    Category VARCHAR(50),
    Monthly_Revenue DECIMAL(15, 2),
    PRIMARY KEY (Sale_Year_Month, Category)
);

-- Populate the table
INSERT INTO Monthly_Category_Sales (Sale_Year_Month, Category, Monthly_Revenue)
SELECT
    DATE_FORMAT(s.Sale_date, '%Y-%m') AS sale_month,
    p.Category,
    SUM(s.Total_price) AS monthly_revenue
FROM Sales s JOIN Products p ON s.Product_id = p.Product_id
GROUP BY sale_month, p.Category
ON DUPLICATE KEY UPDATE Monthly_Revenue = VALUES(Monthly_Revenue);


-- ------------------------------------------------------------------
-- Q6. Joins (Using the University Database Schema)
-- ------------------------------------------------------------------
USE University;

-- Q6.1. Natural Join
-- List student names and the course IDs they have taken.
SELECT name, course_id
FROM student NATURAL JOIN takes;

-- Q6.2. Inner Join
-- Find all instructors and the titles of the courses they teach.
SELECT i.name AS instructor_name, c.title AS course_title
FROM instructor i
JOIN teaches t ON i.ID = t.ID
JOIN course c ON t.course_id = c.course_id;


-- Q6.3. Left Outer Join
-- Display all courses along with their prerequisites.
SELECT c.title AS course_title, p.prereq_id
FROM course c
LEFT OUTER JOIN prereq p ON c.course_id = p.course_id;


-- ------------------------------------------------------------------
-- Q8. Integrity Constraints
-- ------------------------------------------------------------------
USE University;

-- Q8.1. The CHECK constraint for `tot_cred` was already included in the 
-- `CREATE TABLE student` statement in the corrected database script. 
-- Running the ALTER statement below would cause an error.

ALTER TABLE student
ADD CONSTRAINT chk_total_credits CHECK (tot_cred >= 0);

-- Q8.2. Similarly, the foreign key with ON DELETE CASCADE was already 
-- included in the `CREATE TABLE course` statement.
ALTER TABLE course
ADD CONSTRAINT fk_course_dept
FOREIGN KEY (dept_name) REFERENCES department(dept_name)
ON DELETE CASCADE;


-- ------------------------------------------------------------------
-- Q9. Indexes
-- ------------------------------------------------------------------
USE University;

-- Q9.1. Create an index on the Instructor table for the dept_name column
CREATE INDEX idx_instructor_dept_name ON instructor(dept_name);

-- Q9.2. Create an index on the Takes(ID) attribute
CREATE INDEX idx_takes_student_id ON takes(ID);


-- ------------------------------------------------------------------
-- Q10. Authorization
-- ------------------------------------------------------------------
USE University;

/* Note: The following authorization commands require users like 'Amit' and 'some_user'
to exist in your MySQL instance. You may need to create them first or replace
the usernames with actual users on your system before running these commands.
*/

-- Q10.1. Grant SELECT privilege
CREATE USER 'Amit'@'localhost' IDENTIFIED BY 'password';
GRANT SELECT ON instructor TO 'Amit'@'localhost';

-- Q10.2. Create a role and grant it privileges
CREATE ROLE IF NOT EXISTS 'Instructor';
GRANT SELECT ON takes TO 'Instructor';
GRANT UPDATE (tot_cred) ON student TO 'Instructor';

-- Q10.3. Revoke the role from a user
CREATE USER 'Himanshu'@'localhost' IDENTIFIED BY 'test';
GRANT 'Instructor' TO 'Himanshu'@'localhost';
REVOKE 'Instructor' FROM 'Himanshu'@'localhost';

