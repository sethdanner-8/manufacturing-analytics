SELECT
    m.machine_name,
    SUM(pr.defective_units) AS total_defects,
    SUM(pr.units_produced) AS total_units,
    ROUND(
        SUM(pr.defective_units) * 100.0 /
        SUM(pr.units_produced),
        2
    ) AS defect_rate_percent
FROM production_runs pr
JOIN machines m
    ON pr.machine_id = m.machine_id
GROUP BY m.machine_name
ORDER BY defect_rate_percent DESC;