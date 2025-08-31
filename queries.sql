# * is used to return all the data

select * from customer;
select * from order_details;
select * from orders;
select * from product;

#count() only applicable on numerical data. it ignore the duplicates
#count(*) also counts the duplicates

select count(*) from customer;
select count(*) from order_details;
select count(*) from orders;
select count(*) from product;

#sum() function only applicable on numerical data

select sum(sales) from order_details;
select sum(profit) from order_details;

#min() is used to return the minimum value.only numerics

select min(sales) from order_details;
select min(profit) from order_details;

#avg() is used to return the average values

select max(sales) from order_details;
select max(profit) from order_details;

#count() only applicable on numerical data. it ignore the duplicates

select count(profit) from order_details ;
select count(sales) from order_details;

#select statement with where condition

select sales from order_details where sales<=50;
select profit from order_details where profit>=123;

#order by element is used to sort the data in ascending or descending. It is applicable on both numerical and non-numerical
#Select column_name from table_name order by column_name asc or dsc;

select Sales from order_details order by Sales asc;

# group by is used to group the rows that have the same values into summary rows

select Country,count(Segment) from customer group by Country;

# having clause is added to SQL because where keyword cannot be used with aggregate functions

select Country,count(Segment) from customer group by Country having count(Segment)>150;

#inner join is used to return only the rows where there is a match in both tables based on specific conditions

select customer.Customer_Name,orders.Order_ID from customer inner join orders on customer.Customer_ID = orders.Customer_ID;

#left join This join returns all rows from the left table and the matched rows from the right table.
#If there is no match in the right table, NULL values are returned for the columns from the right table


select Product.product_Name,order_details.sales from product left join order_details on product.Product_ID = order_details.Product_ID;

#right join This join returns all rows from the right table and the matched rows from the left table.
#If there is no match in the left table, NULL values are returned for the columns from the left table


select Product.product_Name,order_details.sales from order_details right join product  on product.Product_ID = order_details.Product_ID;

#sub queries is a query inside a query
 #It can also called as nested or inner query

SELECT Product_Name
FROM product
WHERE Product_ID IN (SELECT Product_ID FROM order_details WHERE sales>=500);

























