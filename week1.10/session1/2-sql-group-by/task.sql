
-- 1 row to show count for WHOLE table (WITHOUT GROUP BY)
SELECT restaurant_id, COUNT(*) FROM menu_items;

-- Gives 1 row per restaurant (WITH GROUP BY)
SELECT restaurant_id, COUNT(*) AS num_items FROM menu_items
GROUP BY restaurant_id;

-- 1) How many restaurants are there of each cuisine?
American = 2 | Caribbean = 2 | Chinese = 2 | Greek = 2
Indian = 4 | Italian = 4 | Japanese = 2
Korean = 2 | Lebanese = 2 | Mexican = 2
Thai = 2 | Turkish = 2 | Vietnamese = 2
SELECT cuisine, COUNT(*) AS total_restaurantcuisine FROM restaurants GROUP BY cuisine;

-- 2) How many menu items does each restaurant offer? Show restaurant_id and the count
ID 1 = 10 | ID 2 = 9 ID | 3 = 9  | ID 4 = 10 | ID 5 = 8
ID 6 = 9 | ID 7 = 10 | ID 8 = 10 | ID 9 = 9 | ID 10 = 8
ID 11 = 8 | ID 12 = 9 | ID 13 = 8 | ID 14 = 8 | ID 15 = 9
ID 16 = 9 | ID 17 = 9 | ID 18 = 8 | 1D 19 = 10 | ID 20 = 9
ID 21 = 8 | ID 22 = 9 | ID 23 = 8 | ID 24 = 10 | ID 25 = 10
ID 26 = 8 | ID 27 = 9 | ID 28 = 10 | ID 29 = 9 | ID 30 = 10
SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restuarant_id;

-- 3) What is the average menu item price at each restaurant?
SELECT restaurant_id, AVG(price) AS avg_menuitemprice FROM menu_items GROUP BY restaurant_id;

-- 4) Which restaurant offers the most menu items?
-- Restaurant ID's 1 + 4 + 7 + 8 + 19 + 24 + 25 + 28 + 30 = 10 menu items
SELECT restaurant_id, COUNT(*) AS most_menuitems FROM menu_items GROUP BY restaurant_id;

-- 5) How many orders are there of each status;
Cancelled = 85 | Delivered = 1196 | Out = 3
Placed = 9 | Preparing = 7
SELECT status, COUNT(*) AS order_status FROM orders GROUP BY status;

-- 6) How many orders has each driver delivered?
-- Look at the first row of results, what does a NULL driver_id mean?
-- NULL driver_id = Unknown value (Null until driver_id assigned)
Driver ID = 94 (MOST) | Driver ID NULL = 51 (LEAST)
SELECT driver_id, COUNT(*) AS orders_delivered FROM orders GROUP BY driver_id;

-- 7) What does the difference between the 2 counts tell you on each row?
SELECT restaurant_id, COUNT(*) FROM orders GROUP BY restaurant_id;
-- Rows of how many orders are coming from each restaurant_id
SELECT restaurant_id, COUNT(driver_id) FROM orders GROUP BY restaurant_id;  
-- Rows of how many drivers are coming from each restaurant_id

-- 8) A colleague wants the number of restaurants per cuisine, with the restaurant names. 
-- They run SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine; 
-- It runs without an error, but the name column is misleading.
-- Why? How could you make this work the way they want?
Add COUNT(*) AS restaurants_percuisine