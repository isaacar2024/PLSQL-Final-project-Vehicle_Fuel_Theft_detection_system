-- Phase V: Data Insertion
-- Seeding the database with test data

-- 1. Insert Vehicles
INSERT INTO VEHICLES (plate_number, model, tank_capacity) VALUES ('RAD 123 A', 'Mercedes Actros', 400);
INSERT INTO VEHICLES (plate_number, model, tank_capacity) VALUES ('RAC 555 B', 'Fuso Fighter', 200);

-- 2. Insert Drivers
INSERT INTO DRIVERS (full_name, license_no, assigned_vehicle_id) VALUES ('Namahoro Isaacar', 'RWA001', 1);

-- 3. Insert Holidays (For Security Testing)
INSERT INTO HOLIDAYS VALUES (TO_DATE('2025-12-25', 'YYYY-MM-DD'), 'Christmas Day');

-- 4. Insert Historical Logs
INSERT INTO FUEL_LOGS (vehicle_id, driver_id, fuel_added, current_fuel_level, odometer_reading, station_name) 
VALUES (1, 1, 50, 200, 10000, 'SP Nyabugogo');

COMMIT;