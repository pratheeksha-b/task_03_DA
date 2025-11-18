-- using database superstore
use superstore;
-- Display dataset
Select * from superstore_data;
-- Total rows in a data
select count(*) from superstore_data;
-- Total of profit
select sum(Profit) from superstore_data;
-- Total quantity sold
select sum(Quantity) from superstore_data;
-- Checking Null Values
select * from superstore_data
where `Order ID` IS NULL  
or `Customer ID` IS NULL 
or `Customer Name` IS NULL;
-- Checking null values in country column
select * from superstore_data
where Country is null;
-- Dtypes
describe superstore_data;
select date_format(Order_date,'%d/%m/%Y') as Order_date from superstore_data;
-- Total Profit by segment
select sum(Profit) as Profit_by_Segment, Segment from superstore_data
group by Segment 
order by sum(Profit) desc;
-- Total sales by segment
select Segment,sum(Sales) as Total_Sales from superstore_data
group by Segment
order by Total_Sales desc;
-- Total profit made by United States
select Country, sum(Profit) as Total_Profit from superstore_data
group by Country
order by sum(Profit);
-- Total sales by United States
select Country, sum(Sales) as Total_Sales from superstore_data
group by Country;
-- Top 10 States by Total Profit
select State, sum(Profit) as Total_Profit from superstore_data
group by State
order by sum(Profit) desc limit 10;
-- Top 10 States by Total Sales
select State, sum(Sales) as Total_Sales from superstore_data
group by State
order by sum(Sales) desc limit 10;
-- Top 10 Cities by Total Profit
select city,sum(Profit) from superstore_data
group by City
order by sum(Profit) desc limit 10; 
-- Top 10 Cities by Total Profit
select city,sum(Sales) from superstore_data
group by City
order by sum(Sales) desc limit 10;
select State,City, sum(Sales) as Total_Sales from superstore_data
group by State,City
order by State asc,sum(Sales) desc;
-- Top 10 Cities of California by Profit
select City,sum(Profit) from superstore_data
where State='California'
group by City
order by sum(Profit) desc limit 10;
-- Highest sold category in California(with highest sales)
select Category,sum(Profit) from superstore_data
where State='California'
group by Category
order by sum(Profit) desc limit 10;
-- Category wise profit
select Category,sum(Profit) as Profit_by_Category from superstore_data
group by Category
order by sum(Profit) desc;
-- Highest to Lowest selling products under each category
select Category,`Sub-Category`,sum(Profit) as Profit_by_Category from superstore_data
group by Category,`Sub-Category`
order by Category,sum(Profit) desc;
-- Top loss making products by Category 
select Category,`Sub-Category`,sum(Profit),dense_rank() over (partition by Category order by sum(Profit) asc) as Profit_by_Category from superstore_data
group by Category,`Sub-Category`
order by Category;
-- Top 10 States that contribute highest to Category(technology)
select State,sum(Profit) as Total_Profit from superstore_data
where Category='Technology'
group by State
order by sum(Profit) desc limit 10;
-- The Product that New York(Highest spending city) spends the most on
select `Sub-Category`,sum(Profit) as Total_Profit  from superstore_data
where Category='Technology' and State='New York'
group by `Sub-Category`
order by sum(Profit) desc limit 1;
-- most sold product
select `Sub-Category`, sum(Profit) as Total_Profit from superstore_data
group by `Sub-Category`
order by sum(Profit) desc;
-- state that spends highest on 'Copiers'
select State,sum(Profit) as Total_Profit from superstore_data
where `Sub-Category`='Copiers'
group by State
order by sum(Profit) desc;
-- Product that has made the highest Profit
select `Product Name`,sum(Profit) from superstore_data
group by `Product Name`
order by sum(Profit) desc limit 10;
-- Customer who spent the highest
select `Customer Name`, sum(Profit) as Total_Profit from superstore_data
group by `Customer Name`
order by sum(Profit) desc limit 1;
-- Percentage of Sales each ship mode
select `Ship Mode`,(sum(sales)/(select sum(Sales) from superstore_data))*100 as Avg_ShipMode from superstore_data
group by `Ship Mode`
order by (sum(sales)/(select sum(Sales) from superstore_data))*100;
-- Percentage of Total Quantity each ship mode
select `Ship Mode`,(sum(Quantity))/(select sum(Quantity) from superstore_data)*100 as Avg_quantity from superstore_data
group by `Ship Mode`
order by (sum(Quantity))/(select sum(Quantity) from superstore_data)*100;
-- Repeat customer
select `Customer Name`,count(`Customer Name`) from superstore_data
group by `Customer Name`
order by count(`Customer Name`) desc limit 1;
-- Quantity purchased by customers (qty>100 only)
select `Customer Name`,sum(Quantity) as Total_Quantity from superstore_data
group by `Customer Name`
having Total_Quantity>100
order by sum(Quantity) desc;
-- the most repeat customers
select `Customer Name`,count(`Customer Name`) from superstore_data
group by `Customer Name`
having count(`Customer Name`)>5;
-- Average profit per order by State 
select state, sum(Profit)/count(`Order ID`) as Avg_per_order_profit from superstore_data
group by state
having count(`Order ID`)>100
order by sum(Profit)/count(`Order ID`) desc;
-- Total sales when theres discount offered
select sum(Sales) from superstore_data
where Discount>0;
-- Total sales when theres no discount offered
select sum(Sales) from superstore_data
where Discount=0;
-- Ranking the cities of state based on Total Profit
select State,City,sum(Profit), dense_rank() over (partition by State order by sum(Profit) desc) from superstore_data
group by State, City
order by State;
-- Highest Profit making cities of each state
with cte as(select State,City,sum(Profit), dense_rank() over (partition by State order by sum(Profit) desc) as Ranks from superstore_data
group by State, City
order by State)
select * from cte
where Ranks=1;















 
