-- Phase VII: Advanced Programming (Triggers)

-- 1. Security Trigger: Block Admin Changes on Holidays
CREATE OR REPLACE TRIGGER TRG_RESTRICT_ADMIN_CHANGES
BEFORE INSERT OR UPDATE OR DELETE ON VEHICLES
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM HOLIDAYS WHERE holiday_date = TRUNC(SYSDATE);
    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Security Violation: No changes allowed on Public Holidays.');
    END IF;
END;
/

-- 2. Fraud Prevention Trigger: Block Over-Refueling
CREATE OR REPLACE TRIGGER TRG_CHECK_OVER_REFUEL
BEFORE INSERT ON FUEL_LOGS
FOR EACH ROW
DECLARE
    v_capacity NUMBER;
BEGIN
    SELECT tank_capacity INTO v_capacity FROM VEHICLES WHERE vehicle_id = :NEW.vehicle_id;
    
    IF (:NEW.fuel_added + :NEW.current_fuel_level) > v_capacity THEN
         -- Log the attempt
         PKG_FLEET_MGMT.P_LOG_ALERT(:NEW.vehicle_id, 'OVER_REFUEL', 
            'FRAUD: Attempted to add ' || :NEW.fuel_added || 'L. Capacity exceeded.');
         
         -- Block the transaction
         RAISE_APPLICATION_ERROR(-20003, 'FRAUD ALERT: Fuel amount exceeds tank capacity.');
    END IF;
END;
/