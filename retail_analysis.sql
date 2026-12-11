create database Retail_Analysis;
USE retail_analysis;

DROP TABLE IF EXISTS retail_analysis.online_retails;

CREATE TABLE retail_analysis.online_retails (
  InvoiceNo TEXT,
  StockCode TEXT,
  Description TEXT,
  Quantity TEXT,
  InvoiceDate TEXT,
  UnitPrice TEXT,
  CustomerID TEXT,
  Country TEXT,
  SalesAmount TEXT,
  Month TEXT
);
SET GLOBAL local_infile = 'ON';
TRUNCATE TABLE retail_analysis.online_retails;
SET GLOBAL local_infile = 'ON';
LOAD DATA LOCAL INFILE "C:/temp/Online_Retails.csv"
INTO TABLE retail_analysis.online_retails
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country, SalesAmount, Month);
SELECT COUNT(*) FROM retail_analysis.online_retails;
SELECT * FROM retail_analysis.online_retails LIMIT 5;
ALTER TABLE retail_analysis.online_retails
MODIFY Quantity INT,
MODIFY UnitPrice DOUBLE,
MODIFY SalesAmount DOUBLE;
USE retail_analysis;
select * from online_retails;
-- What is total revenue? 
select round(sum(SalesAmount),2) as total_revenue from online_retails;
-- How many orders were placed?
select count(distinct InvoiceNo) as total_orders from online_retails;
-- What are the top 10 products?
select description as top_10_products, sum(quantity) as total_quantity from online_retails group by description order by total_quantity desc limit 10;
-- Which countries generate most revenue?
select country as most_revenue_country, round(sum(SalesAmount),2) as revenue from online_retails group by country order by revenue desc limit 5;
-- Who are the top 10 customers?
select CustomerID as top_10_customers, round(sum(SalesAmount),2) as revenue from online_retails WHERE CustomerID IS NOT NULL group by CustomerID order by revenue desc limit 10;
-- What is monthly revenue?
select month, round(sum(SalesAmount),2) as revenue from online_retails group by month order by month;
-- What is average order value?
select round(sum(SalesAmount)/count(distinct invoiceNo),2) as avg_order_value from online_retails;
