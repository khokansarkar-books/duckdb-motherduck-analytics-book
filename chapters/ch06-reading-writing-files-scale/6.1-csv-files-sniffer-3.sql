-- Mastering DuckDB and MotherDuck, Section 6.1 CSV files and the sniffer
-- Listing 3 of 3 in this section, as printed in the book.

CREATE TABLE sellers_clean AS
FROM read_csv('sellers_raw.csv', store_rejects = true);

FROM reject_errors;
