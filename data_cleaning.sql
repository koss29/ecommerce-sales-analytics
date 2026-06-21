-- total unique customers 
select count(distinct customername) as tol_customer
from sales_data;

-- data set size 
select count(*)
from sales_data;

-- missing ordered 
select count(*) 
from sales_data
where ordernumber is null;

-- quantities
select count(*)				-- missing 
from sales_data
where QUANTITYORDERED is null;

select min(QUANTITYORDERED), max(QUANTITYORDERED) ,round(avg(quantityordered))  -- min/max 
from sales_data sd;

-- missing price
select count(*)
from sales_data
where PRICEEACH is null;

--  sale
select count(*)						-- misssing
from sales_data
where SALES is null;


select min(SALES), max(sales), round(AVG(sales),2)  -- min/max 
from sales_data sd;

-- order date
select count(*)    -- missing
from sales_data
where orderdate is null;

select min(orderdate) , max(orderdate)  -- min/max 
from sales_data sd;

SELECT														
    min(STR_TO_DATE(orderdate, '%m/%d/%Y')) AS mindate,
    max(STR_TO_DATE(orderdate, '%m/%d/%Y')) as maxdate
FROM sales_data;

ALTER TABLE sales_data
ADD COLUMN order_date DATE;

UPDATE sales_data													
SET order_date = STR_TO_DATE(orderdate, '%m/%d/%Y %H:%i');

SELECT orderdate, order_date
FROM sales_data
LIMIT 10;

 alter table sales_data
 drop column orderdate;
 
-- status
select count(*)
from sales_data
where status is null;

select count(distinct status)
from sales_data;

select distinct status
from sales_data;

-- productcode
select count(*)
from sales_data
where productcode is null;

select count(productcode)     -- total products 928
from sales_data;

select count(distinct productcode)
from sales_data;

-- customer name
select count(*)
from sales_data
where CUSTOMERNAME is null;

SELECT customername
FROM sales_data
WHERE customername <> TRIM(customername);

-- city, state, country
select count(*)
from sales_data
where city is null;

SELECT city
FROM sales_data
WHERE city<> TRIM(city);

select count(*)
from sales_data
where state is null;

SELECT state
FROM sales_data
WHERE state <> TRIM(state);

select count(*)
from sales_data
where country is null;

select distinct COUNTRY
from sales_data;

SELECT country
FROM sales_data
WHERE country <> TRIM(country);

-- deal size
select count(*)
from sales_data
where dealsize is null;


-- duplicates
SELECT OrderNumber,
       ProductCode,
       COUNT(*)
FROM sales_data
GROUP BY OrderNumber, ProductCode
HAVING COUNT(*) > 1;

-- first name 
SELECT CONTACTFIRSTNAME
FROM sales_data
WHERE CONTACTFIRSTNAME <> TRIM(CONTACTFIRSTNAME);

select count(*)
from sales_data
where CONTACTFIRSTNAME is null;

-- last name
SELECT contactlastname
FROM sales_data
WHERE contactlastname <> TRIM(contactlastname);

select count(*)
from sales_data
where contactlastname is null;

SELECT
    SUM(CASE WHEN OrderNumber IS NULL THEN 1 ELSE 0 END) AS ordernumber_nulls,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS sales_nulls,
    SUM(CASE WHEN CustomerName IS NULL THEN 1 ELSE 0 END) AS customer_nulls,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS country_nulls
FROM sales_data;

