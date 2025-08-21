-- =========================================
-- Transform Staging → Core (Dimensions + Fact)
-- =========================================

-- Use core schema
USE DATABASE pharma_dw;
USE SCHEMA core;

-- ----------------------------
-- Load Dimensions
-- ----------------------------
INSERT INTO dim_drug (drug_id, drug_name, therapeutic_class, manufacturer)
SELECT DISTINCT drug_id, drug_name, therapeutic_class, manufacturer
FROM staging.drugs_raw;

INSERT INTO dim_doctor (doctor_id, name, specialty, region)
SELECT DISTINCT doctor_id, name, specialty, region
FROM staging.doctors_raw;

INSERT INTO dim_patient (patient_id, age_group, gender, condition)
SELECT DISTINCT patient_id, age_group, gender, condition
FROM staging.patients_raw;

INSERT INTO dim_pharmacy (pharmacy_id, pharmacy_name, region, type)
SELECT DISTINCT pharmacy_id, pharmacy_name, region, type
FROM staging.pharmacies_raw;

INSERT INTO dim_date (date_id, full_date, year, month, quarter, day_of_week)
SELECT DISTINCT date_id, full_date, year, month, quarter, day_of_week
FROM staging.dates_raw;

-- ----------------------------
-- Load Fact Table
-- ----------------------------
INSERT INTO fact_prescription_sales
SELECT
    prescription_id,
    patient_id,
    doctor_id,
    drug_id,
    pharmacy_id,
    date_id,
    quantity,
    sales_amount
FROM staging.prescription_sales_raw;

