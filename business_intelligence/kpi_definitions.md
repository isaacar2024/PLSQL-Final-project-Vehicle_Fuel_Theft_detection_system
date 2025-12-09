# KPI Definitions

## 1. Theft Attempt Rate
* **Definition:** The frequency of blocked fuel logs classified as fraud.
* **Formula:** `COUNT(Alerts WHERE Type='OVER_REFUEL') / Total Logs Submitted`
* **Target:** 0%

## 2. Fuel Efficiency (Km/L)
* **Definition:** Distance traveled per unit of fuel.
* **Formula:** `(Current_Odo - Previous_Odo) / Fuel_Added`
* **Target:** > 3.5 Km/L for Heavy Trucks.