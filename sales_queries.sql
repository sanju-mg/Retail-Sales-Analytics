CREATE DATABASE salesdb;
use salesdb;

select * from sales_data;

select sum(sales) as total_sales from sales_data;

select count(Product) as no_of_product from sales_data;

select orderID,CustomerName,region,Sales,Product, sum(sales) over(partition by region order by orderID) as sum_sales from sales_data;

select avg(sales) as avg_sales, sum(Profit) as sum_profit  from sales_data order by orderID;

select category,sum(sales) as total_sales from sales_data 
group by Category
order by total_sales ;

