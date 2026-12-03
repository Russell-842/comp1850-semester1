-- SELECT * FROM reward_transactions;
-- SELECT * FROM rewards;
-- SELECT * FROM loyalty_accounts;
-- SELECT * FROM reviews;
-- SELECT * FROM order_items;
-- SELECT * FROM orders;
-- SELECT * FROM drivers;
-- SELECT * FROM menu_items;
-- SELECT * FROM restaurants;
-- SELECT * FROM customers;

-- List of every customer's name for each order that has been made
SELECT orders.order_id, customers.name
FROM orders JOIN customers
ON orders.customer_id = customers.customer_id;

-- How many loyalty account holders are there in each tier? Show the tier and the count.
4 Gold | 21 Silver | 47 bronze
SELECT tier, COUNT(*) FROM loyalty_accounts GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.
SELECT orders.order_id, restaurants.name
FROM orders o JOIN restaurants r
ON orders.order_id = restaurants.order_id;

SELECT o.restaurant_id, r.name
FROM orders o JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;

-- Show each menu item's name next to its restaurant's name.
SELECT r.name, m.name
FROM restaurants r JOIN menu_items m
ON r.restaurant_id = m.restaurant_id;

-- Show each loyalty account's tier next to the customer's name
SELECT c.name, a.tier
FROM customers c JOIN loyalty_accounts a
ON c.customer_id = a.customer_id;
-- customer_id is what both tables have in COMMON

-- List all orders from Italian restaurants, newest first.

-- Show every reward transaction with the reward's name instead of its ID.

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name, COUNT(*) AS num_menu_items
FROM menu_items m JOIN restaurants r
ON m.restaurant_id = r.restaurant_id
GROUP BY r.name 

-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
SELECT r.name, ROUND(AVG(rv.rating), 1)
FROM reviews rv
JOIN orders o ON rv.order_id = o.order_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;