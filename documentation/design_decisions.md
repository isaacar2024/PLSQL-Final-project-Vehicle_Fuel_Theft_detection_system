# Design Decisions

## 1. Usage of PL/SQL Triggers
**Decision:** We implemented validation logic using Database Triggers (`BEFORE INSERT`) rather than Application Code.
**Reason:** This ensures "Zero-Trust" security. Even if a user bypasses the frontend app and tries to inject SQL directly, the database rules still block the fraud.

## 2. Autonomous Transactions for Alerts
**Decision:** The `PKG_FLEET_MGMT` uses `PRAGMA AUTONOMOUS_TRANSACTION`.
**Reason:** We need to log the "Fraud Attempt" into the `ALERTS` table even if the main transaction is rolled back (rejected). Without this, the system would block the fraud but leave no record of it.