-- Phase VII: Audit & Security Queries

-- 1. View Security Alerts (Fraud Attempts)
SELECT * FROM ALERTS ORDER BY created_at DESC;

-- 2. View System Administrative Changes
SELECT * FROM SYSTEM_AUDIT_LOGS ORDER BY action_time DESC;