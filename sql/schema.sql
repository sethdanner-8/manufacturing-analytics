
CREATE TABLE machines (
    machine_id INTEGER PRIMARY KEY,
    machine_name TEXT NOT NULL,
    machine_type TEXT NOT NULL,
    department TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    target_units_per_hour INTEGER NOT NULL
);

CREATE TABLE production_runs (
    run_id INTEGER PRIMARY KEY,
    run_date DATE NOT NULL,
    machine_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    shift TEXT NOT NULL,
    hours_run REAL NOT NULL,
    units_produced INTEGER NOT NULL,
    defective_units INTEGER NOT NULL,
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE downtime_events (
    downtime_id INTEGER PRIMARY KEY,
    run_id INTEGER NOT NULL,
    downtime_minutes INTEGER NOT NULL,
    downtime_reason TEXT NOT NULL,
    notes TEXT,
    FOREIGN KEY (run_id) REFERENCES production_runs(run_id)
);