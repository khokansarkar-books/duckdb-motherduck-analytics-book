-- Mastering DuckDB and MotherDuck, Section 15 Hands-on lab
-- Listing 4 of 6 in this lab, as printed in the book.
-- Needs: a MotherDuck account; the spatial extension.

SELECT run_number, status FROM MD_LIST_FLIGHT_RUNS(flight_id := getvariable('fx_flight'))
ORDER BY run_number DESC LIMIT 1;

FROM marigold_cloud.raw.fx_rates ORDER BY loaded_at DESC;
