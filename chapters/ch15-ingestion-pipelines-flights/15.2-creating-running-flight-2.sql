-- Mastering DuckDB and MotherDuck, Section 15.2 Creating and running a Flight
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account; the spatial extension.

SET VARIABLE fx_flight = (SELECT flight_id FROM MD_LIST_FLIGHTS() WHERE flight_name = 'fx_rates_daily');
SELECT * FROM MD_RUN_FLIGHT(flight_id := getvariable('fx_flight'));

SELECT run_number, status, flight_version, created_at
FROM MD_LIST_FLIGHT_RUNS(flight_id := getvariable('fx_flight'))
ORDER BY run_number DESC LIMIT 5;
