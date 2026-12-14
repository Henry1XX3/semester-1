-- SQLite
-- W1
SELECT m.membership,
ROUND(SUM(t.cost), 2) AS total_cost, COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
WHERE m.membership = 'annual';

SELECT m.membership,
ROUND(SUM(t.cost), 2) AS total_cost, COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
WHERE m.membership = 'pay_as_you_go';

SELECT m.membership,
ROUND(SUM(t.cost), 2) AS total_cost, COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
WHERE m.membership = 'student';
-- W2
SELECT m.first_name, m.last_name,
COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.first_name, m.last_name
HAVING total_trips > 10;
-- W3

-- W4

-- W5