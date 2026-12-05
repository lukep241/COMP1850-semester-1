-- W1
SELECT membership, COUNT(trip_id) AS total_trips, SUM(cost) FROM trips
JOIN members ON trips.member_id = members.member_id
GROUP BY membership
ORDER BY total_trips DESC;


-- W2
SELECT first_name, last_name, COUNT(trip_id) as total_trips FROM members
JOIN trips ON trips.member_id = members.member_id
GROUP BY first_name
HAVING total_trips > 10
ORDER BY total_trips DESC, last_name;


-- W3
SELECT trip_id, last_name, stations.name, duration_mins FROM trips
JOIN members ON members.member_id = trips.member_id
JOIN stations ON stations.station_id = trips.start_station
WHERE duration_mins > 60
GROUP BY trip_id
ORDER BY duration_mins DESC;

-- W4
SELECT name, COUNT(trip_id) AS trip_count FROM stations
JOIN trips ON trips.start_station = stations.station_id
WHERE trips.start_time LIKE '2026-11%'
GROUP BY name
HAVING trip_count > 5
ORDER BY trip_count DESC, name;



-- W5
SELECT last_name, ROUND(SUM(cost), 2) AS total_spent FROM members
JOIN trips ON trips.member_id = members.member_id
JOIN bikes ON bikes.bike_id = trips.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY last_name
HAVING total_spent > 50
ORDER BY total_spent DESC;



-- sqlite3 aire_bikes.db
-- .read task.sql 