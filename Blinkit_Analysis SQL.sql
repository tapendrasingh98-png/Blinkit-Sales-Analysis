CREATE TABLE blinkit (
    item_fat_content VARCHAR(50),
    item_identifier VARCHAR(20),
    item_type VARCHAR(100),
    outlet_establishment_year INT,
    outlet_identifier VARCHAR(20),
    outlet_location_type VARCHAR(20),
    outlet_size VARCHAR(20),
    outlet_type VARCHAR(50),
    item_visibility DECIMAL(10,6),
    item_weight DECIMAL(10,2),
    sales DECIMAL(10,2),
    rating DECIMAL(3,1)
);
Use Blinkit_analysis

Total Sales

Select Sum(sales) As Total_Sales
From Blinkit;


SELECT
item_type,
SUM(sales) AS total_sales
From blinkit
Group by item_type
order by total_sales DESC
Limit 10;


SELECT
    outlet_type,
    SUM(sales) AS sales
FROM blinkit
GROUP BY outlet_type
ORDER BY sales DESC;

Select
outlet_location_type,
Sum(sales) AS sales
From blinkit
Group by outlet_location_type;
Order by desc;

SELECT
AVG(Rating) AS Average_Rating
FROM Blinkit;

Select
Max(Sales) AS highest_sale
From Blinkit


Select
item_fat_content,
Sum(sales) As sales
From Blinkit
Group by item_fat_content;

Select Sum(Sales) As Total_Sales
From Blinkit;

Select Avg(Sales) As Avg_Sales
From Blinkit;

Select
item_type,
Sum(Sales) As Total_Sales
From blinkit
Group BY item_type
order by Total_Sales Desc
Limit 10;

Select
Outlet_type,
Sum(sales) As total_sales
From blinkit
Group by Outlet_type
Order by total_sales Desc;

Select
Outlet_location_type,
Sum(sales) As total_sales
From blinkit
Group by Outlet_location_type
Order by total_sales Desc;


Select
item_type,
Avg(Rating) As avg_rating
From blinkit
Group by item_type
Order By Avg_Rating Desc;

Select
Outlet_size,
Sum(Sales) As Total_sales
From Blinkit
Group BY Outlet_size;

Select
item_type,
Sum(sales) As Total_Sales
From Blinkit
Group by item_type
Order by Total_Sales Desc
Limit 2;

Select
Item_visibility
Sales
From Blinkit;


Select 
2026 - Outlet_Establishment_year As Outlet_age,
Sum(Sales) As total_sales
From Blinkit
Group by Outlet_Establishment_year
Order by Outlet_age;

SELECT COUNT(DISTINCT Outlet_Identifier) AS Total_Outlets
FROM blinkit;
