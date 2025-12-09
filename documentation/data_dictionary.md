# Data Dictionary: Vehicle Fuel Theft Detection System

## 1. TABLE: VEHICLES
Stores physical constraints of the fleet. Critical for validation logic.

| Column Name   | Data Type      | Constraints       | Description                                      |
|---------------|----------------|-------------------|--------------------------------------------------|
| vehicle_id    | NUMBER         | PK, Identity      | Unique system identifier for the vehicle.        |
| plate_number  | VARCHAR2(15)   | UNIQUE, NOT NULL  | Legal license plate (e.g., RAD 123 A).           |
| model         | VARCHAR2(50)   | None              | Vehicle make/model (e.g., Mercedes Actros).      |
| tank_capacity | NUMBER(10,2)   | NOT NULL          | **Critical:** Maximum fuel capacity in Liters.   |
| status        | VARCHAR2(20)   | DEFAULT 'ACTIVE'  | Operational status of the vehicle.               |

## 2. TABLE: FUEL_LOGS
The core transactional table recording every refueling event.

| Column Name        | Data Type      | Constraints | Description                                      |
|--------------------|----------------|-------------|--------------------------------------------------|
| log_id             | NUMBER         | PK, Identity| Unique transaction ID.                           |
| vehicle_id         | NUMBER         | FK (VEHICLES)| Links to the vehicle being refueled.             |
| driver_id          | NUMBER         | FK (DRIVERS) | Links to the responsible driver.                 |
| log_date           | TIMESTAMP      | DEFAULT SYS | Exact time of the refueling event.               |
| fuel_added         | NUMBER(10,2)   | NOT NULL    | Amount of fuel dispensed (Liters).               |
| current_fuel_level | NUMBER(10,2)   | NOT NULL    | Total fuel in tank *after* refueling.            |
| odometer_reading   | NUMBER(10,2)   | NOT NULL    | Mileage at time of refueling (for Km/L calc).    |

## 3. TABLE: ALERTS
Read-only audit table for security violations detected by triggers.

| Column Name   | Data Type      | Constraints       | Description                                      |
|---------------|----------------|-------------------|--------------------------------------------------|
| alert_id      | NUMBER         | PK, Identity      | Unique alert ID.                                 |
| vehicle_id    | NUMBER         | FK (VEHICLES)     | The vehicle involved in the anomaly.             |
| alert_type    | VARCHAR2(50)   | None              | Category: 'OVER_REFUEL' or 'SUDDEN_DROP'.        |
| alert_message | VARCHAR2(500)  | None              | Detailed description of the violation.           |
| created_at    | TIMESTAMP      | DEFAULT SYS       | Exact time the violation occurred.               |

## 4. TABLE: SYSTEM_AUDIT_LOGS
Tracks administrative changes to the system registry.

| Column Name   | Data Type      | Constraints       | Description                                      |
|---------------|----------------|-------------------|--------------------------------------------------|
| audit_id      | NUMBER         | PK, Identity      | Unique log ID.                                   |
| table_name    | VARCHAR2(50)   | None              | The table that was modified (e.g., VEHICLES).    |
| action_type   | VARCHAR2(20)   | None              | INSERT, UPDATE, or DELETE.                       |
| user_name     | VARCHAR2(50)   | None              | Database user who performed the action.          |
| details       | VARCHAR2(4000) | None              | Summary of what was changed.                     |