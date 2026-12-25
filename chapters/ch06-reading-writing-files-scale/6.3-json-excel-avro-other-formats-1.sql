-- Mastering DuckDB and MotherDuck, Section 6.3 JSON, Excel, Avro and other formats
-- Listing 1 of 2 in this section, as printed in the book.

FROM read_xlsx('adjustments_nov.xlsx', sheet = 'Refunds', header = true);
