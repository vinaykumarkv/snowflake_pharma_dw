# etl_runner.py

import os
import json
import snowflake.connector

# -------------------------
# Paths
# -------------------------
BASE_DIR = os.path.dirname(__file__)
CONFIG_FILE = os.path.join(BASE_DIR, "../config/db_config.json")
STAGING_DIR = os.path.join(BASE_DIR, "../staging")
LOAD_SQL_FILE = os.path.join(BASE_DIR, "load_staging.sql")
TRANSFORM_SQL_FILE = os.path.join(BASE_DIR, "transform_core.sql")


def load_config():
    """Load Snowflake config from JSON"""
    with open(CONFIG_FILE, "r") as f:
        return json.load(f)


def connect_snowflake(config):
    """Connect to Snowflake using config"""
    ctx = snowflake.connector.connect(
        user=config["user"],
        password=config["password"],
        account=config["account"],
        warehouse=config["warehouse"],
        database=config["database"],
        schema=config["schema"]
    )
    return ctx


def upload_csv_files(ctx):
    """Upload all CSV files in staging folder to pharma_stage"""
    cs = ctx.cursor()
    cs.execute(f'USE DATABASE {ctx.database};')
    cs.execute(f'USE SCHEMA {ctx.schema};')

    for file_name in os.listdir(STAGING_DIR):
        if file_name.lower().endswith(".csv"):
            file_path = os.path.join(STAGING_DIR, file_name).replace("\\", "/")
            stage_file = f"@pharma_stage/{file_name}"
            print(f"Uploading {file_name} to {stage_file}...")
            cs.execute(f"PUT file://{file_path} {stage_file} OVERWRITE = TRUE;")
    cs.close()


def run_sql_file(ctx, sql_file_path):
    """Execute SQL script file"""
    cs = ctx.cursor()
    with open(sql_file_path, "r") as f:
        sql_commands = f.read()
    print(f"Running {os.path.basename(sql_file_path)}...")
    for cmd in sql_commands.split(";"):
        cmd = cmd.strip()
        if cmd:
            cs.execute(cmd)
    cs.close()


def main():
    config = load_config()
    ctx = connect_snowflake(config)
    try:
        upload_csv_files(ctx)
        run_sql_file(ctx, LOAD_SQL_FILE)
        run_sql_file(ctx, TRANSFORM_SQL_FILE)
        print("✅ ETL completed successfully!")
    finally:
        ctx.close()


if __name__ == "__main__":
    main()
