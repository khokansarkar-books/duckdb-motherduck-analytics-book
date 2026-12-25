-- Mastering DuckDB and MotherDuck, Section 6 Hands-on lab
-- Listing 4 of 6 in this lab, as printed in the book.

COPY (
    SELECT line FROM (VALUES
        ('seller_id;joined_on;rating'),
        ('7;03/11/2025;4.6'),
        ('9;14/02/2026;n/a'),
        ('12;30/02/2026;4.1'),
        ('15;01/06/2026;4.8;extra'),
        ('21;12/12/2026;3.9')
    ) AS t(line)
) TO 'sellers_raw.csv' (HEADER false);
