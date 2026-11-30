.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries
-- sqlite3 leeds_eats.db

-- 1) Write a query to list every driver's "name" from a relation “driver"
SELECT * FROM drivers;

-- 2) Write a query to find menu items("name") that cost more than £10 from relation "menu"
SELECT name, price FROM menu_items WHERE price > 10;

-- 3) Which postcodes match LIKE 'LS2%' ?
SELECT name FROM customers WHERE postcode LIKE 'LS2%';

-- 4) What's wrong with this query?
SELECT name FROM restaurants ORDER BY name LIMIT 3 WHERE cuisine = 'Thai';
-- SHOULD BE (NO ORDER BY name needed):
SELECT name FROM restaurants WHERE cuisine = 'Thai' LIMIT 3;

-- 5) What is the degree of a relation with attributes (columns): id, name and email? 
-- 3 (COLUMNS)
Degree = Attributes/columns in a relation
Cardinality = Number of tuples/rows in a relation
