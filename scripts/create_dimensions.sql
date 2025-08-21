CREATE OR REPLACE TABLE core.dim_drug (
    drug_id INT PRIMARY KEY,
    drug_name STRING,
    therapeutic_class STRING,
    manufacturer STRING
);

CREATE OR REPLACE TABLE core.dim_doctor (
    doctor_id INT PRIMARY KEY,
    name STRING,
    specialty STRING,
    region STRING
);


CREATE OR REPLACE TABLE core.dim_patient (
    patient_id INT PRIMARY KEY,
    age_group STRING,
    gender STRING,
    condition STRING
);


CREATE OR REPLACE TABLE core.dim_pharmacy (
    pharmacy_id INT PRIMARY KEY,
    pharmacy_name STRING,
    region STRING,
    type STRING
);


CREATE OR REPLACE TABLE core.dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE,
    year INT,
    month INT,
    quarter INT,
    day_of_week STRING
);
