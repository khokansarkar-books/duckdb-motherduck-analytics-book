-- Mastering DuckDB and MotherDuck, Section 15 Hands-on lab
-- Listing 3 of 6 in this lab, as printed in the book.
-- Needs: a MotherDuck account; the spatial extension.
-- Replace the <placeholders> with your own values before running.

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
