-- W1
SELECT DISTINCT(members.Membership) as Membership_Type, COUNT(trips.trip_id) as Trip_Count, SUM(trips.cost) as Trip_Cost FROM members
JOIN trips on trips.member_Id = members.member_Id
ORDER BY Trip_Count;
-- W2

-- W3

-- W4

-- W5