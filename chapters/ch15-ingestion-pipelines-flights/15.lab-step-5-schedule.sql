-- Mastering DuckDB and MotherDuck, Section 15 Hands-on lab
-- Listing 6 of 6 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

CALL MD_UPDATE_FLIGHT(
    flight_id := getvariable('fx_flight'),
    schedule_cron := '17 16 * * 1-5'
);
