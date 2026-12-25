-- Mastering DuckDB and MotherDuck, Section 6 Hands-on lab
-- Listing 6 of 6 in this lab, as printed in the book.

CREATE OR REPLACE TABLE sellers_ext AS
FROM read_csv('sellers_raw.csv',
    delim = ';',
    header = true,
    dateformat = '%d/%m/%Y',
    nullstr = 'n/a',
    types = {'seller_id': 'INTEGER', 'rating': 'DECIMAL(3, 1)'},
    store_rejects = true);

FROM sellers_ext;
SELECT line, column_name, error_type, csv_line FROM reject_errors;
