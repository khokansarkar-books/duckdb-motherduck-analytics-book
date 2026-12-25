-- Mastering DuckDB and MotherDuck, Section 2 Hands-on lab
-- Listing 3 of 7 in this lab, as printed in the book.

CREATE TABLE sellers AS FROM 'sellers.csv';
CREATE VIEW orders AS FROM 'orders.parquet';
.tables
