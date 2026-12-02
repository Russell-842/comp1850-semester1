-- sqlite3 aire_bikes.db
-- SELECT * FROM members;
-- SELECT * FROM bikes;
-- SELECT * FROM stations;
-- SELECT * FROM trips;

-- W1
-- members - membership (student, annual, pay as you go)
-- members - member_id (1-25)
-- trips SUM
-- trips cost SUM
SELECT membership AS membership_type, COUNT(*) FROM members GROUP by membership;

-- W2

-- W3

-- W4

-- W5