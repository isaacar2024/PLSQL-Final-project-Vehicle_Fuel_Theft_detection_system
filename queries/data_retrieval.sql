-- Phase V: Data Retrieval Queries

-- 1. Basic View of All Fuel Logs
SELECT * FROM FUEL_LOGS ORDER BY log_date DESC;

-- 2. Join Vehicles with Drivers
SELECT v.plate_number, v.model, d.full_name, d.phone_number
FROM VEHICLES v
JOIN DRIVERS d ON v.vehicle_id = d.assigned_vehicle_id;

-- 3. Get Total Fuel Consumed per Vehicle
SELECT vehicle_id, SUM(fuel_added) as total_fuel
FROM FUEL_LOGS
GROUP BY vehicle_id;