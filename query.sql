use FoodMart;

--1) List firstname, surname and occupation of customers in Burnaby with a name starting with "M" and finishing with
--"y"


SELECT customer_id, c.lname , c.fname, c.occupation
FROM customer c
WHERE city = 'Burnaby' and fname like 'M%y'

-- This SQL query selects the columns fname as name, lname as surname, and occupation
-- from the 'customer' table where the city is 'Burnaby' and the first name (fname)
-- starts with 'M' and ends with 'y'.

--2) List the products bought by only woman customers with a store cost > 2.00

SELECT DISTINCT sf.product_id
FROM customer c
JOIN sales_fact sf ON c.customer_id = sf.customer_id
WHERE sf.store_cost > 2 AND c.gender = 'F'

EXCEPT

SELECT DISTINCT sf.product_id
FROM customer c
JOIN sales_fact sf ON c.customer_id = sf.customer_id
WHERE sf.store_cost > 2 AND c.gender = 'M'



-- If I want to retrieve the names of the products, I would perform a join between
-- the previous query and the 'product' table, extracting the names from the 'product'
-- table based on the matching product IDs in the join condition

SELECT DISTINCT p.product_name
FROM product p
JOIN (
    SELECT DISTINCT sf.product_id as id
    FROM customer c
    JOIN sales_fact sf ON c.customer_id = sf.customer_id
    WHERE sf.store_cost > 2 AND c.gender = 'F'

    EXCEPT

    SELECT DISTINCT sf.product_id as id
    FROM customer c
    JOIN sales_fact sf ON c.customer_id = sf.customer_id
    WHERE sf.store_cost > 2 AND c.gender = 'M'
) AS query ON query.id = p.product_id;




--This SQL query retrieves the distinct product_id from the 'sales_fact' table for female
-- customers (c.gender = 'F') where the store cost (sf.store_cost) is greater than 2.
-- It then excludes the distinct product_id for male customers (c.gender = 'M') with the
-- same condition on store cost.
-- The EXCEPT clause fetches the products that were bought by female customers with a
-- store cost greater than 2 but were not bought by male customers with the same condition.

--3) List of products (ID and name of the product) bought in 1998 and belonging to the brand "Washington" or
--"Bravo".

SELECT Distinct p.product_id, p.product_name
FROM time_by_day tbd join sales_fact sf on tbd.time_id = sf.time_id join product p on p.product_id = sf.product_id
WHERE tbd.the_year = 1998 and (p.brand_name = 'Washigton' or p.brand_name = 'Bravo')

-- This query selects distinct pairs of product_id and product_name.
-- It joins the 'time_by_day,' 'sales_fact,' and 'product' tables based on their respective keys (time_id and product_id).
-- It filters the results based on the conditions:
-- tbd.the_year = 1998
-- selecting products with the specified brand names (p.brand_name = 'Washington' OR p.brand_name = 'Bravo').


--4) List the products bought only in 1998

SELECT DISTINCT p.product_name
FROM time_by_day tbd join sales_fact sf on tbd.time_id =sf.time_id join product p on p.product_id = sf.product_id
WHERE tbd.the_year = 1998

EXCEPT

SELECT DISTINCT p.product_name
FROM time_by_day tbd join sales_fact sf on tbd.time_id =sf.time_id join product p on p.product_id = sf.product_id
WHERE tbd.the_year <> 1998

--Explanation:

-- The first part of the query retrieves distinct product names for products sold in the year 1998.
-- The second part of the query excludes distinct product names for products sold in any year other than 1998.
-- So, the result of this query would be the distinct product names that were sold
-- exclusively in the year 1998.


--5) List the products (indicating the code and the name) bought with the promotion "Price Winners" and that in 1997
--have been bought at least once with store sales > 15.00, while in 1998 with store sales > 10.00.

SELECT p.product_id, p.product_name
FROM product p
JOIN sales_fact sf ON p.product_id = sf.product_id
JOIN promotion p2 ON p2.promotion_id = sf.promotion_id
JOIN time_by_day tbd ON tbd.time_id = sf.time_id
WHERE (p2.promotion_name = 'Price Winners')
    AND (((tbd.the_year = 1997) AND sf.store_sales > 15.00)
    OR ((tbd.the_year = 1998) AND sf.store_sales > 10.00))
    
-- Explanation:

-- This SQL query retrieves information about products, including the product_id and product_name,
-- from 'product' table alias as p.
-- It joins the 'product,' 'sales_fact,' 'promotion,' and 'time_by_day' tables based on their keys.
-- It filters the results based on the conditions:
-- p2.promotion_name = 'Price Winners' and
-- ((tbd.the_year = 1997 AND sf.store_sales > 15.00) or (tbd.the_year = 1998 AND sf.store_sales > 10.00))
-- So, the query returns information about products that meet the specified criteria related to
-- the 'Price Winners' promotion and store sales in the years 1997 and 1998.
    
 --6) List customers (indicating the firstname, surname, and number of children) who bought products of the category
--"Fruit" in January 1997 or "Seafood" January 1998.
 
SELECT c.customer_id, c.lname, c.fname, c.total_children
FROM product_class pc
JOIN product p on pc.product_class_id = p.product_class_id
JOIN sales_fact sf on p.product_id = sf.product_id
JOIN customer c on c.customer_id = sf.customer_id
JOIN time_by_day tbd on tbd.time_id = sf.time_id
WHERE (pc.product_category = 'Fruit' and tbd.the_month = 'January' and tbd.the_year = 1997)
OR (pc.product_category = 'Seafood' and tbd.the_month = 'January' and tbd.the_year = 1998)

--Explanation:

--It selects distinct columns customer, lname, fname, and total_children from 'customer' table alias as c.
--It joins the 'product_class,' 'product,' 'sales_fact,' 'customer,' and 'time_by_day'
--tables based on their keys.
--It filters the results based on the conditions:
--(pc.product_category = 'Fruit' AND tbd.the_month = 'January' AND tbd.the_year = 1997) or
--(pc.product_category = 'Seafood' AND tbd.the_month = 'January' AND tbd.the_year = 1998)
--So, the query returns distinct customer information for customers who made purchases
--in the product categories 'Fruit' in January 1997 or 'Seafood' in January 1998.

--7) List store cities with at least 100 active customers in September 1998.

SELECT DISTINCT s.store_city
FROM store s
JOIN sales_fact sf on s.store_id = sf.store_id
JOIN time_by_day tbd on sf.time_id = tbd.time_id
WHERE tbd.the_month = 'September' and tbd.the_year = 1998
GROUP BY s.store_city
HAVING COUNT(DISTINCT sf.customer_id ) >= 100

-- Explanation:

--It selects the store_city column from the 'store' table alias as s.
--It joins the 'store,' 'sales_fact,' and 'time_by_day' tables based on their keys.
--It filters the results based on the conditions that the month is 'September' and the year is '1998'.
--It groups the results by store_city.
--It applies the HAVING clause to filter the results, ensuring that the count of distinct
--customer IDs (sf.customer_id) associated with each store is greater than or equal to 100.
--So, the query returns the store cities where the number of distinct customers is at least 100.


--8) List for each store country the number of female customers and the number of male customers. Order the result
--with respect to the store country.

WITH tab_F as (
SELECT s.store_country as country, COUNT(DISTINCT c.customer_id)as FEMALE
FROM store s
JOIN sales_fact sf on s.store_id = sf.store_id
JOIN customer c on c.customer_id = sf.customer_id
WHERE c.gender = 'F'
GROUP BY s.store_country
),
tab_M as (
SELECT s.store_country as country, COUNT(DISTINCT c.customer_id) as MALE
FROM store s
JOIN sales_fact sf on s.store_id = sf.store_id
JOIN customer c on c.customer_id = sf.customer_id
WHERE c.gender = 'M'
GROUP BY s.store_country)

SELECT tab_F.country, tab_F.FEMALE as FEMALE, tab_M.MALE as MALE
FROM tab_F full join tab_M on tab_F.country = tab_M.country
ORDER BY tab_F.country


--Explanation:

--The first common table expression (tab_F) counts the distinct female customers for each store country.
-- The second common table expression (tab_M) counts the distinct male customers for each store country.
-- The final SELECT statement joins these two tables using a FULL JOIN on the store country and
-- retrieves the country, count of female customers (FEMALE), and count of male customers (MALE).
-- The result is ordered by country.
-- This query provides a comparison of the counts of distinct female and male customers
-- for each store country.

--9) For each month provide the number of distinct customers who bought at least 10 distinct product categorie



SELECT tbd.the_month as M, COUNT(DISTINCT sf.customer_id) as NUMB_OF_COUSTEMER
FROM product_class pc
JOIN product p on pc.product_class_id = p.product_class_id
JOIN sales_fact sf on p.product_id = sf.product_id
JOIN time_by_day tbd  on tbd.time_id = sf.time_id
GROUP BY tbd.the_month
HAVING COUNT(DISTINCT pc.product_category) >= 10


-- Explanation:

-- The query counts the number of distinct customers for each month. It involves joining
-- the 'product_class,' 'product,' 'sales_fact,' and 'time_by_day' tables based on their keys.
-- The results are grouped by month, and only months with purchases from at least 10 distinct
-- product categories are considered.

--10) Given the year 1998, provide for each store and month the average gain with respect to the number of customers
--and the ration of that value with respect to yearly gain of that store. Thus, assuming that the average gain with
--respect to the number of customers of a store is the number K and that the yearly gain of that store is T, then the
--ratio is K/T



-- Part 1: Given the year 1998, provide for each store and month the average gain with respect to the number of customers

-- First part:
SELECT
    s.store_id,
    tbd.the_month,
    AVG(sf.store_sales - sf.store_cost) AS avg_month
FROM
    store s
JOIN
    sales_fact sf ON s.store_id = sf.store_id
JOIN
    time_by_day tbd ON tbd.time_id = sf.time_id
WHERE
    tbd.the_year = 1998
GROUP BY
    s.store_id,
    tbd.the_month
ORDER BY
    s.store_id,
    tbd.the_month;
   
 -- Explanation:
   
 -- The query retrieves the average profit per month (avg_month) for each store (s.store_id)
 -- during the year 1998. It involves joining the 'store,' 'sales_fact,' and 'time_by_day'
 -- tables based on their keys. The results are grouped by store ID and month, and the
 -- average profit is calculated as the difference between store sales and store cost.
 -- The final output is ordered by store ID and month.


   
 -- Second part
WITH tab1 AS (
    SELECT
        s.store_id AS storeID,
        tbd.the_month AS mese,
        AVG(sf.store_sales - sf.store_cost) AS avg_month
    FROM
        store s
    JOIN
        sales_fact sf ON s.store_id = sf.store_id
    JOIN
        time_by_day tbd ON tbd.time_id = sf.time_id
    WHERE
        tbd.the_year = 1998
    GROUP BY
        s.store_id,
        tbd.the_month
),
tab2 AS (
    SELECT
        s.store_id AS storeID,
        SUM(sf.store_sales - sf.store_cost) AS yearly_gain
    FROM
        store s
    JOIN
        sales_fact sf ON s.store_id = sf.store_id
    JOIN
        time_by_day tbd ON tbd.time_id = sf.time_id
    WHERE
        tbd.the_year = 1998
    GROUP BY
        s.store_id
)
SELECT
    tab1.storeID AS STOREID,
    tab1.mese AS MESE,
    tab1.avg_month AS AVG_per_month,
    tab1.avg_month / tab2.yearly_gain AS RATIO
FROM
    tab1
JOIN
    tab2 ON tab1.storeID = tab2.storeID;
    
   
 --Explanation:

-- The first temporary view (tab1)retrieves the average profit per month (avg_month)
-- for each store (s.store_id) during the year 1998,
-- including the average monthly gain (avg_month), based on the sales and cost data.
-- The second temporary view (tab2) calculates the yearly gain for each store
-- as difference of sf.store_sales - sf.store_cost and after that applying aggregate function sum() to
-- this difference
--The final SELECT statement combines data from tab1 and tab2 to retrieve the store ID (storeID),
--month (mese), average monthly gain (AVG_per_month), and a ratio calculated as the average
--monthly gain divided by the yearly gain (RATIO).


