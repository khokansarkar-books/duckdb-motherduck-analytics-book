-- Mastering DuckDB and MotherDuck, Section 19.2 Roles
-- Listing 1 of 2 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE ROLE finance;
GRANT ROLE explorer TO ROLE finance;        -- platform permissions of an Explorer
GRANT ROLE finance TO USER priya;           -- assign it to a person
