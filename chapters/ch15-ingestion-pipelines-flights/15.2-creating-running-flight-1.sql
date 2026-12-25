-- Mastering DuckDB and MotherDuck, Section 15.2 Creating and running a Flight
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account.

SELECT flight_id, flight_name, current_version
FROM MD_CREATE_FLIGHT(
    name := 'fx_rates_daily',
    source_code := $flight$
import duckdb
print("hello from a Flight")
$flight$,
    requirements_txt := 'duckdb==2.0.1',
    schedule_cron := '17 16 * * 1-5',
    instance_type := 'F4'
);
