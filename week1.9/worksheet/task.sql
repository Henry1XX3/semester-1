.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- SQLite
SELECT * FROM stations 
WHERE name = 'Holbeck Village';

SELECT * FROM stations;

SELECT * FROM members;

SELECT * FROM stations
WHERE capacity > 16;

SELECT * FROM stations
WHERE capacity < 12;

SELECT bike_id FROM bikes
WHERE year_added LIKE '%22';

SELECT COUNT(*) FROM stations;

SELECT COUNT(*) FROM bikes;

SELECT COUNT(*) FROM members;

SELECT COUNT(*) FROM trips;

PRAGMA table_info('members');

SELECT COUNT(*) 
FROM sqlite_master 
WHERE type = 'table';

UPDATE trips
SET cost = 0
WHERE duration_mins < 5;