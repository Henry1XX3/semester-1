-- SQLite
-- W1
SELECT m.membership,
ROUND(SUM(t.cost), 2) AS total_cost, COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership;
-- W2
SELECT m.first_name, m.last_name,
COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.first_name, m.last_name
HAVING total_trips > 10;
-- W3
SELECT t.trip_id, m.last_name,
t.start_station, t.duration_mins
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY t.trip_id, m.last_name, t.start_station, t.duration_mins
HAVING t.duration_mins > 60;
-- W4
SELECT s.name, COUNT(t.trip_id) AS total_trips
FROM stations s
JOIN trips t ON s.station_id = t.start_station
GROUP BY s.name
HAVING t.start_time LIKE '2026-11%' AND total_trips > 5;
-- W5
SELECT m.last_name, COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
GROUP BY m.last_name
HAVING b.bike_type = 'electric' AND SUM(t.cost) > 50
ORDER BY total_trips DESC;