-- Mastering DuckDB and MotherDuck, Section 6.3 JSON, Excel, Avro and other formats
-- Listing 2 of 2 in this section, as printed in the book.

SELECT status, count(*)
FROM read_avro('shipments/*.avro')
GROUP BY ALL;
