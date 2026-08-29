INSERT INTO machines (
    machine_id,
    machine_name,
    machine_type,
    department
)
VALUES
    (1, 'Mixer 01', 'Industrial Mixer', 'Mixing'),
    (2, 'Mixer 02', 'Industrial Mixer', 'Mixing'),
    (3, 'Filler 01', 'Filling Line', 'Packaging' ),
    (4, 'Crimper 01', 'Lid Crimper', 'Packaging');
INSERT INTO products (
    product_id,
    product_name,
    category,
    target_units_per_hour
)
VALUES
    (1, 'Construction Adhesive', 'Adhesives', 85),
    (2, 'Roof Coating', 'Coatings', 70),
    (3, 'Concrete Sealant', 'Sealants', 90),
    (4, 'Patch Compound', 'Repair Materials', 75);
INSERT INTO production_runs (
    run_id,
    run_date,
    machine_id,
    product_id,
    shift,
    hours_run,
    units_produced,
    defective_units
)
VALUES
    (1, '2026-08-01', 1, 1, 'Day', 8.0, 650, 12),
    (2, '2026-08-01', 2, 2, 'Day', 8.0, 520, 8),
    (3, '2026-08-02', 3, 3, 'Day', 7.5, 610, 15),
    (4, '2026-08-02', 4, 4, 'Day', 8.0, 560, 6),
    (5, '2026-08-03', 1, 2, 'Night', 7.0, 430, 11),
    (6, '2026-08-03', 2, 1, 'Night', 8.0, 625, 9),
    (7, '2026-08-04', 3, 4, 'Day', 8.0, 545, 18),
    (8, '2026-08-04', 4, 3, 'Night', 7.5, 590, 7);
INSERT INTO downtime_events (
    downtime_id,
    run_id,
    downtime_minutes,
    downtime_reason,
    notes
)
VALUES
    (1, 1, 18, 'Material Shortage', 'Waiting for raw material delivery'),
    (2, 2, 35, 'Mechanical Issue', 'Mixer motor overheating'),
    (3, 3, 22, 'Changeover', 'Product change and cleanup'),
    (4, 4, 12, 'Quality Check', 'Additional inspection required'),
    (5, 5, 48, 'Mechanical Issue', 'Pump lost pressure'),
    (6, 6, 15, 'Operator Delay', 'Delayed startup'),
    (7, 7, 40, 'Material Shortage', 'Packaging material unavailable'),
    (8, 8, 10, 'Changeover', 'Product changeover');