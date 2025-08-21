import snowflake.connector
import json

# Load config
with open("C:\DataEngineer\Projects\snowflake_pharma_dw\config\snowflake_config.json") as f:
    config = json.load(f)

try:
    # Create connection
    conn = snowflake.connector.connect(
        user=config["user"],
        password=config["password"],
        account=config["account"],
        warehouse=config.get("warehouse", "pharma_wh"),
        database=config.get("database", "pharma_dw"),
        schema=config.get("schema", "core")
    )

    cur = conn.cursor()
    cur.execute("SELECT CURRENT_VERSION();")
    version = cur.fetchone()

    print(f"✅ Connection successful! Snowflake version: {version[0]}")

    cur.close()
    conn.close()

except Exception as e:
    print("❌ Connection failed:")
    print(e)
