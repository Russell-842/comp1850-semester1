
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

-- 1) Leeds Eats has 30 restaurants
SELECT COUNT(*) FROM restaurants;

-- 2a) Most expensive menu item price = 15.95
SELECT MAX(price) FROM menu_items;

-- 2b) Cheapest menu item price = 3.5
SELECT MIN(price) FROM menu_items;

-- 3) Average rating of an order = 3.81 (2 decimal places)
SELECT ROUND(AVG(rating), 2) AS avg_rating FROM reviews;

-- 4)VEGETARIAN menu items = 144
SELECT SUM(is_vegetarian) FROM menu_items;

-- 5) Delivery fee total Leeds Eats has charged = 3083.24 (2 decimal places)
SELECT ROUND(SUM(delivery_fee), 2) AS total_deliveryfees FROM orders;

-- 6) Orders placed in November 2026 = 1300
SELECT COUNT(2026-11) FROM orders;

-- 7a) 180 (number of ROWS)
SELECT COUNT(*) FROM customers;

-- 7b) 124 (phone numbers given)
SELECT COUNT(phone) FROM customers;