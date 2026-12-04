-- Make sure in the RIGHT directory (be SPECIFIC)
    -- cd week1.10/session1/1-sql-basic-aggregates

-- sqlite3 leeds_eats.db

-- SELECT * FROM reviews;
-- SELECT * FROM order_items;
-- SELECT * FROM orders;
-- SELECT * FROM drivers;
-- SELECT * FROM menu_items;
-- SELECT * FROM restaurants;
-- SELECT * FROM customers;

-- Email #1
-- What is the average delivery fee across all our orders? (2 decimal places)
SELECT ROUND (AVG(delivery_fee), 2) AS avg_delivery_fee FROM orders;
-- The average delivery fee across all orders is £2.37

-- Email #2
-- How many customers do we have with no phone number on file?
SELECT COUNT(*) FROM customers WHERE phone IS NULL;
-- There are 56 customers with no phone number on file

-- Email #3 
-- How many restaurants do we have for each type of cuisine?


-- Email #4 
-- How many orders don't have a driver yet? (NULL)


-- Email #5
-- Which restaurant has had the most orders? (restaurant ID is fine)


-- Email #6
-- What's the most orders any one driver has delivered?


-- Email #7 
-- Which star rating (1 to 5) do customers give most often?


-- Email #8
-- Which cuisines have more than 3 restaurants?


-- Email #9
-- Is it true every restaurant offers at least one menu item? And which restaurant has the fewest items?

-- Email #10
--  Has any customer been referred by more than 1 person?
-- If not, can you tell me who has referred the most new customers?

