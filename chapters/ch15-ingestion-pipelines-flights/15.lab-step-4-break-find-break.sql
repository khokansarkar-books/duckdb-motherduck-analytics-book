-- Mastering DuckDB and MotherDuck, Section 15 Hands-on lab
-- Listing 5 of 6 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

CALL MD_UPDATE_FLIGHT(
    flight_id := getvariable('fx_flight'),
    config := MAP {'FX_URL': 'https://api.frankfurter.dev/v1/latest?base=XXX'}
);
SELECT * FROM MD_RUN_FLIGHT(flight_id := getvariable('fx_flight'));
