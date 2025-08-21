import snowflake.connector
import json
from pathlib import Path

# Load Snowflake config
with open("../config/snowflake_config.json") as f:
    config = json.load(f)

# Connect to Snowflake
conn = snowflake.connector.connect(
    user=config["user"],
    password=config["password"],
    account=config["account"],
    warehouse=config["warehouse"],
    database=config["database"],
    schema=config["schema"]
)
cur = conn.cursor()

# Directory with SQL files
sql_dir = Path(__file__).parent

# Order of execution
sql_files = ["create_schemas.sql", "create_dimensions.sql", "create_fact.sql"]

for file_name in sql_files:
    file_path = sql_dir / file_name
    print(f"Running {file_name}...")
    with open(file_path, "r") as f:
        sql_script = f.read()
        for stmt in sql_script.split(";"):
            stmt = stmt.strip()
            if stmt:
                cur.execute(stmt)
    print(f"{file_name} executed successfully.\n")

cur.close()
conn.close()
