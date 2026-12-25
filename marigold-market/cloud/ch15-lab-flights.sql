-- Chapter 15 hands-on lab: Ingestion and Pipelines with Flights
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account (a free account is enough for most steps) and the
-- marigold.duckdb database from the local labs. Run each step by hand in the DuckDB CLI.
-- Replace any <placeholders> first. Not tested by run_all.py (needs a cloud account).


-- Step 1. Create the target table.
-- ------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS marigold_cloud.raw;
CREATE TABLE IF NOT EXISTS marigold_cloud.raw.fx_rates (
    rate_date DATE, base VARCHAR, currency VARCHAR, rate DECIMAL(12, 6),
    loaded_at TIMESTAMP DEFAULT now()
);


-- Step 2. Write the Flight.
-- ------------------------------------------------------------
-- (Python step: see ch15_flight_main.py in this folder)


-- Step 3. Create and run it.
-- ------------------------------------------------------------
SELECT flight_id FROM MD_CREATE_FLIGHT(
    name := 'fx_rates_daily',
    source_code := $flight$ <paste main.py here> $flight$,
    requirements_txt := 'duckdb==2.0.1',
    instance_type := 'F4',
    metadata := MAP {'chart': 'flowchart TD
  extract[Fetch rates]:::extract --> transform[Shape rows]:::transform
  transform --> load[Write table]:::load
  load --> verify{Rates present?}:::check'}
);

SET VARIABLE fx_flight = (SELECT flight_id FROM MD_LIST_FLIGHTS() WHERE flight_name = 'fx_rates_daily');
SELECT * FROM MD_RUN_FLIGHT(flight_id := getvariable('fx_flight'));

SELECT run_number, status FROM MD_LIST_FLIGHT_RUNS(flight_id := getvariable('fx_flight'))
ORDER BY run_number DESC LIMIT 1;

FROM marigold_cloud.raw.fx_rates ORDER BY loaded_at DESC;


-- Step 4. Break it and find the break.
-- ------------------------------------------------------------
CALL MD_UPDATE_FLIGHT(
    flight_id := getvariable('fx_flight'),
    config := MAP {'FX_URL': 'https://api.frankfurter.dev/v1/latest?base=XXX'}
);
SELECT * FROM MD_RUN_FLIGHT(flight_id := getvariable('fx_flight'));


-- Step 5. Schedule it.
-- ------------------------------------------------------------
CALL MD_UPDATE_FLIGHT(
    flight_id := getvariable('fx_flight'),
    schedule_cron := '17 16 * * 1-5'
);

