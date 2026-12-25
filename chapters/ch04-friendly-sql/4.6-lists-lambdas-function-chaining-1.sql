-- Mastering DuckDB and MotherDuck, Section 4.6 Lists, lambdas and function chaining
-- Listing 1 of 4 in this section, as printed in the book.

SELECT [10, 20, 30] AS amounts;                       -- a list literal
SELECT [x * 1.18 FOR x IN [10, 20, 30]] AS gross;      -- transform each element
SELECT [x FOR x IN [5, 50, 500] IF x >= 50] AS large;  -- filter elements
SELECT [10, 20, 30][2];                                 -- indexing starts at 1: 20
SELECT [10, 20, 30, 40][2:3];                           -- slicing: [20, 30]
