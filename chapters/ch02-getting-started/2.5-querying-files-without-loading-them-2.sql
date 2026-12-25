-- Mastering DuckDB and MotherDuck, Section 2.5 Querying files without loading them
-- Listing 2 of 5 in this section, as printed in the book.

SELECT *
FROM read_csv('sellers.csv',
              delim = ';',
              header = true,
              dateformat = '%d/%m/%Y');

SELECT *
FROM read_parquet('exports/orders_*.parquet');
