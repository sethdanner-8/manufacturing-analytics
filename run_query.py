import sqlite3
from pathlib import Path
base_folder = Path(__file__).parent
database_path = base_folder / "data" / "manufacturing.db"
query_path = base_folder / "sql" / "analysis.sql"
connection = sqlite3.connect(database_path)
cursor = connection.cursor()
with open(query_path, "r", encoding="utf-8") as file:
    query = file.read()
cursor.execute(query)
columns = [description[0] for description in cursor.description]
rows = cursor.fetchall()
print(columns)
for row in rows:
    print(row)
connection.close()