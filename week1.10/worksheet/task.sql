-- W1
SELECT members.Membership as Membership_Type,COUNT(trips.trip_id) as Trip_Count, SUM(trips.cost) as Trip_Cost FROM trips
JOIN members on trips.member_Id = members.member_Id
GROUP BY members.Membership
ORDER BY Trip_Count DESC;
-- W2
SELECT members.first_name as First_Name, members.last_name as Last_Name, COUNT(trips.trip_id) as Trip_Count  FROM trips
JOIN members on trips.member_Id = members.member_Id
GROUP BY members.member_Id
Having Trip_Count > 10
ORDER BY Trip_Count DESC,Last_Name;
-- W3
SELECT trips.trip_id, members.last_name, stations.name,trips.duration_mins as duration FROM trips
JOIN members on trips.member_Id = members.member_Id
JOIN stations on stations.station_id = trips.start_station
WHERE duration > 60
ORDER BY duration DESC;
-- W4
SELECT stations.name as Station_Name, COUNT(trips.trip_id) as Trip_Count FROM trips
JOIN stations on stations.station_id = trips.start_station
WHERE trips.start_time LIKE '2026-11-%'
GROUP BY Station_Name
HAVING Trip_Count > 5
ORDER BY Trip_Count DESC, Station_Name;
-- W5
SELECT members.last_name as Last_Name, ROUND(SUM(trips.cost),2) as Total_Spend FROM trips
JOIN members on trips.member_Id = members.member_Id
JOIN bikes on bikes.bike_id = trips.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY members.member_Id
HAVING Total_Spend > 50
ORDER BY Total_Spend DESC;