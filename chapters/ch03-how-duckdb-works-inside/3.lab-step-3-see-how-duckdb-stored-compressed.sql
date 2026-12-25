-- Mastering DuckDB and MotherDuck, Section 3 Hands-on lab
-- Listing 4 of 8 in this lab, as printed in the book.

SELECT column_name,
       compression,
       count(*) AS segments
FROM pragma_storage_info('orders_tbl')
GROUP BY ALL
ORDER BY column_name, compression;
