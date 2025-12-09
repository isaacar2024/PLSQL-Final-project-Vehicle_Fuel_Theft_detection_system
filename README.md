# Vehicle Fuel Theft Detection System
**Student Name:** Namahoro Isaacar  
**Student ID:** 28281  
**Institution:** Adventist University of Central Africa (AUCA)  
**Project:** PL/SQL Capstone (INSY 8311)  

## 1. Project Overview
**Problem Statement:** SATOR RWANDA LTD faces significant financial losses due to fuel theft, specifically through "over-refueling" fraud (logging more fuel than a tank can hold) and unauthorized administrative tampering.

**Objectives:** 1.  **Prevent Fraud:** Implement a "Zero-Trust" database that blocks unrealistic fuel logs using PL/SQL Triggers.
2.  **Automate Auditing:** secure all administrative changes to the vehicle registry.
3.  **Enhance Decision Making:** Provide real-time efficiency metrics ($Km/L$) for fleet managers.

## 2. Quick Start Instructions
1.  Navigate to `database/scripts/`.
2.  Run the master script to create the schema and packages.
3.  Execute the test queries in `queries/audit_queries.sql` to verify security.

## 3. Documentation Links
* [Data Dictionary](documentation/data_dictionary.md)
* [System Architecture](documentation/architecture.md)
* [BI Requirements](business_intelligence/bi_requirements.md)

---

## 4. Project Structure (Phase VIII Compliance)

```text
your-project-repo/
├── README.md
├── database/
│   └── scripts/                # Contains CREATE, INSERT, Package, and Trigger logic
├── queries/
│   ├── data_retrieval.sql      # Basic SELECTs and Joins
│   ├── analytics_queries.sql   # Performance analysis using F_CALCULATE_EFFICIENCY
│   └── audit_queries.sql       # Queries to view ALERTS and SYSTEM_AUDIT_LOGS
├── business_intelligence/
│   ├── bi_requirements.md      # Stakeholder needs and reporting frequency
│   ├── dashboards.md           # Mockups of the Fleet Manager Dashboard
│   └── kpi_definitions.md      # Formulas for Theft Rate and Efficiency
├── documentation/
│   ├── data_dictionary.md      # Table definitions and constraints
│   ├── architecture.md         # ER Diagram and Logic Flow
│   └── design_decisions.md     # Justification for using Triggers vs. App Logic
└── screenshots/
    ├── database_objects/       # Evidence of Table and Package creation
    ├── test_results/           # Evidence of ORA-20003 Fraud Block
    └── oem_monitoring/         # Audit log evidence