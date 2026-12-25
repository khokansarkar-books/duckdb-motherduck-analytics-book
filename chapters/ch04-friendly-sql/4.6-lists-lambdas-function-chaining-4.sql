-- Mastering DuckDB and MotherDuck, Section 4.6 Lists, lambdas and function chaining
-- Listing 4 of 4 in this section, as printed in the book.

SELECT upper(trim(seller_name)) FROM sellers;
SELECT seller_name.trim().upper() FROM sellers;
