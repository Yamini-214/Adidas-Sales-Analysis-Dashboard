 create database adidas_sales;
 use adidas_sales;
 select  distinct country   from  adidas_sales_dataset_rows;
 CREATE TABLE  adidas_sales_dataset_rows (
    Order_ID VARCHAR(20),
    Date DATE,
    Year INT,
    Month VARCHAR(20),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Region VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    Sales_Channel VARCHAR(50),
    Units_Sold INT,
    Price_per_Unit DECIMAL(10,2),
    Total_Revenue DECIMAL(15,2),
    Total_Cost DECIMAL(15,2),
    Profit DECIMAL(15,2),
    Product_Color VARCHAR(30),
    Product_Size VARCHAR(20),
    Discount_Percentage INT
);
select *from adidas_sales_dataset_rows;


#Total Records Count
SELECT COUNT(*) AS Total_Records
FROM adidas_sales_dataset_rows;

#Total Revenue

SELECT SUM(Total_Revenue) AS Total_Revenue
FROM adidas_sales_dataset_rows;

#Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM adidas_sales_dataset_rows;

#Top 5 Products_Name  by Revenue
SELECT Product_Name 
       ,SUM(Total_Revenue) AS Revenue
FROM adidas_sales_dataset_rows
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 5;

#Category-wise Sales

SELECT Category,
       SUM(Total_Revenue) AS Revenue
FROM adidas_sales_dataset_rows
GROUP BY Category;

#Region-wise Profit
SELECT Region,
       SUM(Profit) AS Profit
FROM adidas_sales_dataset_rows
GROUP BY Region
ORDER BY Profit DESC;

#Country-wise Revenue
SELECT Country,
       SUM(Total_Revenue) AS Revenue
FROM adidas_sales_dataset_rows
GROUP BY Country
ORDER BY Revenue DESC;

#Monthly Revenue Trend
SELECT Month,
       SUM(Total_Revenue) AS Revenue
FROM adidas_sales_dataset_rows
GROUP BY Month;

#Sales Channel Performance as total revenue and total profit
SELECT Sales_Channel,
       SUM(Total_Revenue) AS Revenue,
       SUM(Profit) AS Profit
FROM adidas_sales_dataset_rows
GROUP BY Sales_Channel;

#Highest Profit Order Entire Data of 1
SELECT *
FROM adidas_sales_dataset_rows
ORDER BY Profit DESC
LIMIT 1;

#Average Discount
SELECT AVG(Discount_Percentage) AS Avg_Discount
FROM adidas_sales_dataset_rows;

#Top 10 Cities by Revenue

SELECT City,
       SUM(Total_Revenue) AS Revenue
FROM adidas_sales_dataset_rows
GROUP BY City
ORDER BY Revenue DESC;

#top selling product
SELECT Product_Name,
       SUM(Total_Revenue) AS Revenue
FROM adidas_sales_dataset_rows
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 5;