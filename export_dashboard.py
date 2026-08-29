import sqlite3
import csv
from pathlib import Path

base_folder = Path(__file__).parent

database_path = base_folder / "data" / "manufacturing.db"
output_path = base_folder / "data" / "dashboard_data.csv"

connection = sqlite3.connect(database_path)
cursor = connection.cursor()

query = """
SELECT
    pr.run_date,
    m.machine_name,
    m.machine_type,
    m.department,
    p.product_name,
    p.category,
    pr.shift,
    pr.hours_run,
    pr.units_produced,
    pr.defective_units,
    p.target_units_per_hour,
    ROUND(
        pr.units_produced * 100.0 /
        (p.target_units_per_hour * pr.hours_run),
        1
    ) AS efficiency_percent,
    ROUND(
        pr.defective_units * 100.0 /
        pr.units_produced,
        2
    ) AS defect_rate_percent,
    d.downtime_minutes,
    d.downtime_reason,
    d.notes
FROM production_runs pr
JOIN machines m
    ON pr.machine_id = m.machine_id
JOIN products p
    ON pr.product_id = p.product_id
LEFT JOIN downtime_events d
    ON pr.run_id = d.run_id;
"""

cursor.execute(query)

columns = [description[0] for description in cursor.description]
rows = cursor.fetchall()

with open(output_path, "w", newline="", encoding="utf-8") as file:
    writer = csv.writer(file)
    writer.writerow(columns)
    writer.writerows(rows)

connection.close()

print("Dashboard data exported successfully!")