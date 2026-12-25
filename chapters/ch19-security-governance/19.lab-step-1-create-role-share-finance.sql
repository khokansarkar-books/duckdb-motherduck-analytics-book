-- Mastering DuckDB and MotherDuck, Section 19 Hands-on lab
-- Listing 1 of 4 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE ROLE finance;
GRANT ROLE explorer TO ROLE finance;

CREATE SHARE finance_marts FROM marigold_cloud (ACCESS RESTRICTED, INCLUDE_PATTERN 'marts.*');
GRANT READ ON SHARE finance_marts TO ROLE finance;
