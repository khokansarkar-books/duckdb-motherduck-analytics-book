-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 3 of 8 in this lab, as printed in the book.

CONNECT mg;
SELECT count(*) FROM staging.orders;
FROM mg.query('SELECT current_database()');   -- ask the server which database it is in
DISCONNECT;
SELECT current_database();                     -- memory: you are back home
