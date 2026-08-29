import sqlite3
from pathlib import Path

base_folder = Path(__file__).parent
database_path = base_folder / "data" / "manufacturing.db"
schema_path = base_folder / "sql" / "schema.sql"
seed_path = base_folder / "sql" / "seed.sql"

if database_path.exists():
    database_path.unlink()

connection = sqlite3.connect(database_path)
connection.execute("PRAGMA foreign_keys = ON;")

with open(schema_path, "r", encoding="utf-8") as file:
    connection.executescript(file.read())

with open(seed_path, "r", encoding="utf-8") as file:
    connection.executescript(file.read())

connection.commit()
connection.close()

print("Manufacturing database created successfully!")