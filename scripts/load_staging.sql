-- =========================================
-- Load Staging Data
-- =========================================

-- Use database and staging schema
USE DATABASE pharma_dw;
USE SCHEMA staging;

-- Create Stage
CREATE OR REPLACE STAGE pharma_stage;

-- ----------------------------
-- Create Staging Tables
-- ----------------------------
CREATE OR REPLACE TABLE drugs_raw (
    drug_id INT,
    drug_name STRING,
    therapeutic_class STRING,
    manufacturer STRING
);

CREATE OR REPLACE TABLE doctors_raw (
    doctor_id INT,
    name STRING,
    specialty STRING,
    region STRING
);

CREATE OR REPLACE TABLE patients_raw (
    patient_id INT,
    age_group STRING,
    gender STRING,
    condition STRING
);

CREATE OR REPLACE TABLE pharmacies_raw (
    pharmacy_id INT,
    pharmacy_name STRING,
    region STRING,
    type STRING
);

CREATE OR REPLACE TABLE prescription_sales_raw (
    prescription_id INT,
    patient_id INT,
    doctor_id INT,
    drug_id INT,
    pharmacy_id INT,
    date_id INT,
    quantity INT,
    sales_amount FLOAT
);

CREATE OR REPLACE TABLE dates_raw (
    date_id INT,
    full_date DATE,
    year INT,
    month INT,
    quarter INT,
    day_of_week STRING
);

-- ----------------------------
-- Copy CSVs from Stage
-- ----------------------------
COPY INTO drugs_raw
FROM @pharma_stage/drugs.csv
FILE_FORMAT=(TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);

COPY INTO doctors_raw
FROM @pharma_stage/doctors.csv
FILE_FORMAT=(TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);

COPY INTO patients_raw
FROM @pharma_stage/patients.csv
FILE_FORMAT=(TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);

COPY INTO pharmacies_raw
FROM @pharma_stage/pharmacies.csv
FILE_FORMAT=(TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);

COPY INTO prescription_sales_raw
FROM @pharma_stage/prescription_sales.csv
FILE_FORMAT=(TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);

COPY INTO dates_raw
FROM @pharma_stage/dates.csv
FILE_FORMAT=(TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);

