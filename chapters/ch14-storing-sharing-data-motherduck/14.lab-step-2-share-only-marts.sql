-- Mastering DuckDB and MotherDuck, Section 14 Hands-on lab
-- Listing 2 of 8 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE SHARE marigold_reporting FROM marigold_cloud (
    ACCESS ORGANIZATION, UPDATE AUTOMATIC, INCLUDE_PATTERN 'marts.*'
);
