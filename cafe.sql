use cafe_sales;
show tables;
select count(*) from cafes;

#Display First 10 records 
select * from cafes limit 10;

#Calculate Total sales 
select sum(Total_Sales)as Total_Sales from cafes; 

#Total Numbers of Orders
select count(*) as total_orders from cafes;

#Total Quantity Sold 
select sum(Quantity) as Total_Quantity from cafes;


#Total Average Sales 
Select Avg(Total_Sales) as Average_Sales from cafes;

#Category wise Total Sales 
select category,sum(Total_Sales) as Total_Sales
from cafes
group by category 
order by Total_Sales desc;

#Payment Method Wise Total_Sales
select payment_method,
sum(Total_Sales) as Total_Sales
from cafes 
group by Payment_Method
order by Total_Sales desc;

#Cafe location wise Total_Sales 
select cafe_location ,
sum(Total_Sales) as Total_Sales
from cafes
group by Cafe_Location
order by Total_Sales desc;


#Product Wise Total_Sales 
select product_name,
sum(Total_Sales) as Total_Sales
from cafes 
group by Product_Name
order by Total_Sales desc;


#Monthly Sales Analysis 
SELECT
    DATE_FORMAT(
        STR_TO_DATE(Order_Date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS Sales_Month,
    SUM(Total_Sales) AS Total_Sales
FROM cafes
GROUP BY Sales_Month
ORDER BY Sales_Month ASC;

#Category wise quantity sold 
select category ,
sum(Quantity) as Total_Quantity
from cafes
group by category 
order by Total_Quantity desc;

#Payment method wise Transaction
select payment_Method ,
count(*) as Total_Transactions 
from cafes
group by Payment_Method
order by Total_Transactions desc;

#Customer Type Wise Total Sales 
select Customer_Type ,
sum(Total_Sales) as Total_Sales from 
cafes
group by Customer_Type
order by Total_Sales Desc;


#Product Wise Average Sales
select Product_Name,
Avg(Total_Sales) as Average_sales
from cafes 
group by Product_Name
order by Average_Sales desc;

#Cafe location wise Transaction
select Cafe_Location,
count(*) as Total_Transactions 
from cafes 
group by Cafe_Location
order by Total_Transactions desc;

#Customer Type Wise quantity sold 
select Customer_Type,
Sum(Quantity) as Total_Quantity 
from cafes 
group by Customer_Type order by Total_Quantity desc;

#Time Slot wise Total Sales 
select 
case 
when hour(Order_Time)<12 Then 
'Morning'
when hour(Order_Time)<16 Then 
'Afternoon'
when hour(Order_Time)<20 then
'Evening'
Else 'Night'
end as Time_Slot,
sum(Total_Sales) as Total_Sales 
from cafes 
group by 
case
when hour(Order_Time)<12 Then 
'Morning'
when hour(Order_Time)<16 Then 
'Afternoon'
when hour(Order_Time)<20 then
'Evening'
Else 'Night'
end
order by Total_Sales
desc;

#Payment Method Wise Quantity Sold 
select Payment_Method,
sum(Quantity) as Total_Quantity
from cafes 
group by Payment_Method
order by Total_Quantity
desc; 

#Product Wise Total Transactions 
select Product_Name,
count(*) as Total_Transactions 
from cafes 
group by  Product_Name
order by Total_Transactions desc;

#Customer Type Wise Average Sales 
select Customer_Type,
Avg(Total_sales) as Average_Sales
from cafes 
group by Customer_Type
order by Average_Sales desc;

#Monthly transactions Analysis
select 
date_format(STR_TO_DATE(order_date,'%d-%m-%Y'),
'%Y-%m')
as Sales_Month,
count(*) as Total_Transactions 
from cafes 
group by Sales_Month
order by Sales_Month Asc;

#Time Slot Wise Transactions 
select 
case 
when hour(Order_Time)<12 Then 
'Morning'
when hour(Order_Time)<16 Then 
'Afternoon'
when hour(Order_Time)<20 then
'Evening'
Else 'Night'
end as Time_Slot,
count(*) as Total_Transactions
from cafes 
group by 
case
when hour(Order_Time)<12 Then 
'Morning'
when hour(Order_Time)<16 Then 
'Afternoon'
when hour(Order_Time)<20 then
'Evening'
Else 'Night'
end
order by Total_Transactions
desc;

#Cafe Location Wise Average 
select Cafe_Location ,
Avg(Total_Sales) as Average_Sales 
from cafes 
group by Cafe_Location
order by Average_Sales 
desc;

#category Wise average quantity 
select category,
Avg(Quantity) as Average_Quantity
from cafes 
group by Category 
order by Average_Quantity desc;

#Top 5 best selling Products 
select Product_Name,
sum(Total_Sales) as Total_Sales 
from Cafes 
group by Product_Name
order by Total_Sales desc limit 5;

#top 5 best selling products by quantity 
select Product_Name,
sum(Quantity) as Total_Quantity 
from cafes 
group by Product_Name
order by Total_Quantity 
desc 
limit 5;

#Highest Sales Day 
select str_to_date(order_date,'%d-%m-%Y')
as Sales_Date,
sum(Total_Sales) as Total_Sales
from cafes
group by Sales_Date 
order by Total_Sales
desc limit 1;

#Lowest Sales day 
select  str_to_date(order_date,'%d-%m-%Y')
as Sales_Date,
sum(Total_Sales) as Total_Sales
from cafes
group by Sales_Date 
order by Total_Sales
asc limit 1;

#Weekend Vs Weekday Sales 
select 
case 
when dayofweek(str_to_date(order_date,'%d-%m-%Y'))
In(1,7) then 'Weekend'
else 'weekday'
end as Day_Type,
sum(Total_Sales) as Total_Sales
from cafes 
group by case
when dayofweek(str_to_date(order_date,'%d-%m-%Y'))
In(1,7) then 'Weekend'
else 'weekday'
end;

#Highest Sales category 
select Category,
sum(Total_Sales) as Total_sales 
from cafes 
group by
 category 
 order by Total_Sales desc limit 1;
 
 
 #highest Sales Product
select Product_Name,
avg(Total_Sales) as Average_sales 
from cafes 
group by
 Product_Name
 order by Average_Sales desc limit 1;
 