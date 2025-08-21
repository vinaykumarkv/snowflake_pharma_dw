# Pharma Data Warehouse Project in Snowflake

## Overview
This project implements a **star-schema Data Warehouse** in Snowflake for the pharma domain. It includes:

- **Fact table**: Prescription sales
- **Dimension tables**: Dates, Doctors, Drugs, Patients, Pharmacies
- ETL process in Python to **load CSV data** into staging tables and transform it into the warehouse.
## Database Schema

This project uses a **Star Schema** model for prescription sales.

![Database Schema](docs/star_schema.png)

## Folder Structure

snowflake_pharma_dw/
  scripts/
    etl_runner.py
    run_sql.py
    snowflake_connection_test.py
    create_schemas.sql
    create_dimensions.sql
    create_fact.sql
    load_staging.sql
  staging/
    dates.csv
    doctors.csv
    drugs.csv
    patients.csv
    pharmacies.csv
    prescription_sales.csv
  config/
    db_config.json
  README.md

## Requirements

- Python 3.8+
- Dependencies: pandas, snowflake-connector-python
- Snowflake account and warehouse
- CSV files in `staging/` folder

## Setup

1. Activate Python virtual environment:

(.venv) C:\DataEngineer\Projects\snowflake_pharma_dw\scripts> .\.venv\Scripts\activate
pip install -r requirements.txt

2. Configure Snowflake credentials in `config/db_config.json`:

{
    "user": "<YOUR_USERNAME>",
    "password": "<YOUR_PASSWORD>",
    "account": "<YOUR_ACCOUNT>",
    "warehouse": "<YOUR_WAREHOUSE>",
    "database": "PHARMA_DW",
    "schema": "PUBLIC"
}

## Usage

1. Test Snowflake connection:

python snowflake_connection_test.py

2. Run ETL (loads staging CSVs and transforms into warehouse tables):

python etl_runner.py

## SQL Scripts

- create_schemas.sql → creates database and schema
- create_dimensions.sql → creates dimension tables
- create_fact.sql → creates fact table
- load_staging.sql → loads CSVs from stage to staging tables

## Notes

- Ensure Snowflake **stage exists** before uploading CSVs:

CREATE OR REPLACE STAGE pharma_stage;

- All CSVs must be in the `staging/` folder.
- Python script handles **uploading, loading, and transforming** automatically.

## Troubleshooting

- Stage not found → check database and schema selection:

USE DATABASE PHARMA_DW;
USE SCHEMA PUBLIC;

- FileNotFoundError → make sure SQL files are in the path defined in etl_runner.py.

## License

MIT License

## Contact

For issues or contributions, contact the project maintainer.
