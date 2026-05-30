CREATE DATABASE Sales_Project;
USE Sales_Project;
CREATE TABLE sales_data (
Order_ID VARCHAR(50),
    Order_Date VARCHAR(50),
    Customer_Name VARCHAR(100),
    Region VARCHAR(50),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2),
    Quantity INT
);
select * from sales_data;
-- TOTAL SALES
SELECT SUM(sales) AS Total_Sales
 FROM sales_data;
 -- insight total sales is 141612.
 
 -- TOTAL PROFIT
 SELECT ROUND(SUM(SALES),2) AS Total_Profit
 FROM sales_data;
 -- insight total profit is 178239.
 
 -- TOTAL ORDER 
 SELECT COUNT(DISTINCT Order_ID) AS Total_Orders
 FROM sales_data;
 -- insight total order is 418.
 
 -- SALES BY REGION 
 SELECT Region,SUM(sales) AS Total_Sales
 FROM sales_data 
 GROUP BY Region
ORDER BY Total_Sales DESC ;
 -- INSIGHT TOTAL SALE BY REGION
 
 -- TOTAL PROFIT BY REGION
 SELECT Region,SUM(Profit) AS  Total_Profit
 FROM sales_data 
 GROUP BY Region
ORDER BY Total_Profit DESC ;

-- TOP 10 PRODUCT BY SALE
SELECT Product_Name,SUM(sales) AS Total_Sales
FROM sales_data
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;
-- INSIGHT-TOP 10 PERFORMING PRODUCTS AMONG THEM LEXMARK  IS LEADING THE LIST.

-- TOP PROFITABLE PRODUCT
SELECT Product_Name,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_data
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 10;
-- INSIGHT TOP 10 PROFITABLE PRODUCT AMONG THEM FELLOWES PB500 IS LEADING WITH HIGH MARGIN.

SELECT Category,SUM(sales) as Total_sales
FROM sales_data
GROUP BY Category ORDER BY Total_sales DESC;
-- iINSIGHT CATEGORY WISE TOTAL SALES TECHNOLOGY IS AT THE TOP OF LIST.

SELECT Category,SUM(Profit) as Total_profit
FROM sales_data
GROUP BY Category ORDER BY Total_profit DESC;
-- INSIGHTS FURNITURE IS A LOSS MAKING CATEGORY WHILE TECHNOLOGY AND OFFICE SUPPLIES ARE GIVING NEARLY EQUAL PROFIT.

-- AVERAGE ORDER VALUE
SELECT SUM(sales)/COUNT(DISTINCT Order_ID)
AS AOV
FROM sales_data;
--  THE AVEAGE ORDER VALUE OIS 458.79.

SELECT Product_Name,
       SUM(Quantity) AS Total_Quantity
FROM sales_data
GROUP BY Product_Name
ORDER BY Total_Quantity DESC
LIMIT 10;
-- Most Sold Products

SELECT Product_Name,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_data
GROUP BY Product_Name
ORDER BY Total_Profit ASC
LIMIT 10;
-- Least Profitable Products

SELECT Customer_Name,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10; 
-- Top Customers by Sales

SELECT Customer_Name,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Profit DESC
LIMIT 10;
-- Top Customers by Profit

SELECT Sub_Category,
       ROUND(SUM(Sales),2) AS Sales,
       ROUND(SUM(Profit),2) AS Profit
FROM sales_data
GROUP BY Sub_Category
ORDER BY Profit DESC;
-- Sub-Category Performance

SELECT Product_Name,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_data
GROUP BY Product_Name
HAVING SUM(Profit) < 0; 
-- Products with Negative Profit

SELECT Region,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC
LIMIT 1;
-- Highest Sales Region

SELECT Product_Name,
       SUM(Sales) AS Total_Sales,
       RANK() OVER(
           ORDER BY SUM(Sales) DESC
       ) AS Sales_Rank
FROM sales_data
GROUP BY Product_Name;
-- Rank Products by Sales

SELECT MONTH(STR_TO_DATE(Order_Date, '%m/%d/%Y')) AS Month_No,
       SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Month_No
ORDER BY Month_No;
-- MONTHLY SALES TREND

SELECT MONTH(STR_TO_DATE(Order_Date, '%m/%d/%Y')) AS Month_No,
       SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Month_No
ORDER BY Month_No;
-- MONTHLY PROFIT TREND
