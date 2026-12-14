-- SQLite
-- W1
SELECT m.membership,
COUNT(t.trip_id) AS total_trips, ROUND(SUM(t.cost), 2) AS total_cost
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership;
-- W2
SELECT m.first_name, m.last_name,
COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.first_name, m.last_name
HAVING total_trips > 10
ORDER BY total_trips DESC, m.last_name ASC;
-- W3
SELECT t.trip_id, m.last_name,
s.name, t.duration_mins
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN stations s ON t.start_station = s.station_id
GROUP BY t.trip_id, m.last_name, s.name, t.duration_mins
HAVING t.duration_mins > 60
ORDER BY t.duration_mins DESC;
-- W4
SELECT name, COUNT(*)
FROM trips t
JOIN stations s ON t.start_station = s.station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.name
HAVING COUNT(*) > 5
ORDER BY COUNT(*) DESC, s.name ASC;

-- W5
SELECT m.last_name, COUNT(CASE WHEN b.bike_type = 'electric' THEN t.trip_id END) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.last_name
HAVING SUM(t.cost) > 50
ORDER BY total_trips DESC;