create database ind_ecom;
use ind_ecom;
show tables;
-- ---------------- Verifying if the data is exported correctly -----------
select count(*) from customers;
select count(*) from products;
select count(*) from sales;

-- checking the data--
select * from customers;
describe customers;
alter table customers
rename column ï»¿Customer_ID to Customer_ID;  -- the making the column data clean


select * from products;
alter table products
rename column ï»¿Product_ID to Product_ID; -- same here 

select * from sales;
describe sales;
alter table sales
rename column ï»¿Order_ID to Order_ID; -- same here

-- Converting dates imported as text to date 
set sql_safe_updates=0; -- sql safe updates wont allow to run update query without where clause,so i turned it off 
update sales set Order_Date=str_to_date(Order_Date ,'%Y-%m-%d');-- setting the text into date formatt
update sales set Delivery_Date=str_to_date(Delivery_Date ,'%Y-%m-%d');
update customers set Registration_Date=str_to_date(Registration_Date ,'%Y-%m-%d');
set sql_safe_updates=1; -- turning on the sql safe update 

alter table customers modify Registration_Date date;
Alter table sales modify Delivery_Date date;
Alter table sales modify Order_Date date; -- setting the column type to date 

-- Count of customers who ordered in 2026 in descending order grouped by location

select c.State , count(c.Customer_ID) as Count_of_customers_2026 from customers c inner join sales s on c.Customer_ID=s.Customer_ID where s.Order_Date>='2026-01-01'group by c.State order by count(c.Customer_ID) desc;

-- What's total revenue, orders, and average order value (AOV)? ================================================================================
select round(sum(Quantity * Unit_Price),2) as total_revenue from sales where Order_Status not in ('Returned' ,'Cancelled'); -- Total Revenue

select count(distiOrder_ID) as total_orders from sales; -- Total Orders

select round(sum(Quantity * Unit_Price)/count(Order_ID),2)  as Average_Order_Value from sales; -- AOV

-- Monthly revenue trend: growth or decline? Any seasonality (Diwali, sales events)? ==================================================
SELECT
  DATE_FORMAT(Order_Date, '%Y-%m') AS month,
  ROUND(SUM(Quantity * Unit_Price), 2) AS revenue,
  LAG(ROUND(SUM(Quantity * Unit_Price), 2)) OVER (ORDER BY DATE_FORMAT(Order_Date, '%Y-%m')) AS prev_month_revenue
FROM sales
WHERE Order_Status NOT IN ('Returned', 'Cancelled')
GROUP BY month
ORDER BY month asc;


-- ==============================Which categories and products drive most revenue? ================================================
SELECT 
    p.Product_ID,
    p.Category,
    p.Brand,
    ROUND(SUM(s.Unit_Price * s.Quantity)) AS total_revenue
FROM
    sales s
        INNER JOIN
    products p ON s.Product_ID = p.Product_ID
GROUP BY p.Category , p.Brand , p.Product_ID
ORDER BY total_revenue DESC;


-- Who are the top 10% customers by spend?
SELECT DISTINCT
    s.Customer_ID,
    c.Customer_Name,
    ROUND(SUM(s.Unit_Price * s.Quantity), 2) AS revenue
FROM
    sales s
        INNER JOIN
    customers c ON s.Customer_ID = c.Customer_ID
GROUP BY s.Customer_ID , c.Customer_Name
ORDER BY revenue DESC
LIMIT 2500;

-- =====================Customer segmentation using RFM (recency, frequency, monetary). =============================================

SELECT 
    Customer_ID,
    DATEDIFF((SELECT 
                    MAX(Order_date)
                FROM
                    sales),
            MAX(Order_Date)) AS recency,
    COUNT(DISTINCT Order_ID) AS frequency,
    ROUND(SUM(Quantity * Unit_Price))
FROM
    sales
GROUP BY Customer_ID
ORDER BY recency;

-- =======================Which cities/states bring the most revenue? Where are the untapped ones? =======================================
SELECT 
    c.City,
    COUNT(DISTINCT s.Customer_ID) AS customers_ordered,
    COUNT(DISTINCT c.Customer_ID) AS customers_from_city,
    (COUNT(DISTINCT s.Customer_ID) * 100) / COUNT(DISTINCT c.Customer_ID) AS Conversion_pct,
    ROUND(SUM(s.Quantity * s.Unit_Price) / COUNT(DISTINCT c.Customer_ID),
            2) AS rev_per_cus,
    ROUND(SUM(s.Quantity * s.Unit_Price), 2) AS revenue
FROM
    sales s
        RIGHT JOIN
    customers c ON s.Customer_ID = c.Customer_ID
        AND s.Order_Status NOT IN ('Returned' , 'Cancelled')
GROUP BY City
ORDER BY revenue;

-- ===========================Best and worst sellers; which products are slow movers? ====================================================
SELECT * FROM products;
SELECT * FROM sales;
SELECT p.Product_Name ,round(sum(s.Quantity*s.Unit_Price),2)as total_revenue,
 sum(s.Quantity) AS Unit_sold,
 DENSE_RANK() OVER(ORDER BY round(sum(s.Quantity*s.Unit_Price),2) DESC)AS Rank_selling 
 FROM 
 sales s INNER JOIN products p 
 ON s.Product_ID=p.Product_ID 
 GROUP BY p.Product_Name LIMIT 10; -- TOP 10 Best sellers(DESC)
 
 SELECT p.Product_Name ,round(sum(s.Quantity*s.Unit_Price),2)as total_revenue,
 sum(s.Quantity) AS Unit_sold,
 DENSE_RANK() OVER(ORDER BY round(sum(s.Quantity*s.Unit_Price),2) ASC)AS Rank_selling 
 FROM 
 sales s INNER JOIN products p 
 ON s.Product_ID=p.Product_ID 
 GROUP BY p.Product_Name LIMIT 10; -- TOP 10 Worst sellers (ASC)
 
 