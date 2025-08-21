CREATE OR REPLACE TABLE core.fact_prescription_sales (
    prescription_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    drug_id INT,
    pharmacy_id INT,
    date_id INT,
    quantity INT,
    sales_amount DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES core.dim_patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES core.dim_doctor(doctor_id),
    FOREIGN KEY (drug_id) REFERENCES core.dim_drug(drug_id),
    FOREIGN KEY (pharmacy_id) REFERENCES core.dim_pharmacy(pharmacy_id),
    FOREIGN KEY (date_id) REFERENCES core.dim_date(date_id)
);
