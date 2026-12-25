-- Mastering DuckDB and MotherDuck, Section 6.1 CSV files and the sniffer
-- Listing 2 of 3 in this section, as printed in the book.

SELECT *
FROM read_csv('sellers_raw.csv',
    delim = ';',
    header = true,
    dateformat = '%d/%m/%Y',
    nullstr = 'n/a',
    types = {'rating': 'DECIMAL(3, 1)'});
