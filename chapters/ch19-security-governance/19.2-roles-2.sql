-- Mastering DuckDB and MotherDuck, Section 19.2 Roles
-- Listing 2 of 2 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

GRANT READ ON SHARE finance_marts TO ROLE finance;
GRANT READ ON SHARE marigold_reporting TO ROLE explorer;   -- everyone in the organization
