-- Mastering DuckDB and MotherDuck, Section 4.6 Lists, lambdas and function chaining
-- Listing 2 of 4 in this section, as printed in the book.
-- Needs: the spatial extension.

SELECT list_transform([10, 20, 30], lambda x: x * 1.18);
SELECT list_filter([5, 50, 500], lambda x: x >= 50);
SELECT list_reduce([1, 2, 3, 4], lambda acc, x: acc + x);
