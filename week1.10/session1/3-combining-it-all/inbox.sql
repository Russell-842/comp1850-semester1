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
SELECT cuisine, COUNT(*) AS total_restaurants FROM restaurants GROUP BY cuisine;
American = 2 | Caribbean = 2 | Chinese = 2 | Greek = 2 |
Indian = 4 | Italian = 4 | Japanese = 2 | Korean = 2 |
Lebanese = 2 | Mexican = 2 | Thai = 2 | Turkish = 2 |
Vietnamese = 2 |

-- Email #4 
-- How many orders don't have a driver yet? (NULL)
SELECT COUNT(*) FROM orders WHERE driver_id IS NULL;
-- There are 51 orders without a driver yet

-- Email #5
-- Which restaurant has had the most orders? (restaurant ID is fine)
SELECT restaurant_id, COUNT(*) AS most_orders FROM orders GROUP BY restaurant_id;
-- Restaurant ID #1 has had 200 orders

-- Email #6
-- What's the most orders any one driver has delivered?
SELECT driver_id, COUNT(*) AS most_orders_delivered FROM orders WHERE status = 'delivered' GROUP BY driver_id ORDER BY most_orders_delivered DESC;
-- Driver ID #17 has delivered the most orders with 87

-- Email #7 
-- Which star rating (1 to 5) do customers give most often?
SELECT rating, COUNT(*) AS most_common_star_rating FROM reviews GROUP BY rating ORDER BY most_common_star_rating DESC;
-- The star rating of 5 is given most often at 158 times

-- Email #8
-- Which cuisines have more than 3 restaurants?
SELECT cuisine, COUNT(*) AS more_than_3_restaurants FROM restaurants GROUP BY cuisine HAVING more_than_3_restaurants > 3;
-- Both Indian and Italian cuisines have more than 3 restaurants

-- Email #9
-- Is it true every restaurant offers at least one menu item? And which restaurant has the fewest items?
SELECT restaurant_id, COUNT(*) AS at_least_one_menuitem FROM menu_items GROUP BY restaurant_id HAVING COUNT(*) > 0;
-- Yes, every restaurant offers at least 1 menu item and all between 8-10 items each

-- Email #10
--  Has any customer been referred by more than 1 person?
-- If not, can you tell me who has referred the most new customers?
SELECT referred_by, COUNT(*) AS most_referrals 
FROM customers GROUP BY referred_by 
ORDER BY most_referrals DESC;
-- Customers 67 + 6 have been referred 2 times
-- 150 customers have not been referred by anyone
-- The rest have not been referred by anyone
