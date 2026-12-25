-- Mastering DuckDB and MotherDuck, Section 14.3 Shares
-- Listing 1 of 2 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE SHARE marigold_reporting FROM marigold_cloud (
    ACCESS ORGANIZATION,
    VISIBILITY DISCOVERABLE,
    UPDATE AUTOMATIC,
    INCLUDE_PATTERN 'marts.*'
);
