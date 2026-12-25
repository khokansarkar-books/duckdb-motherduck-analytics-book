-- Mastering DuckDB and MotherDuck, Section 2 Hands-on lab
-- Listing 1 of 7 in this lab, as printed in the book.

COPY (
    SELECT
        i AS seller_id,
        'Seller ' || i AS seller_name,
        ['IN', 'GB', 'US', 'DE', 'NL'][1 + (i % 5)] AS country,
        DATE '2023-01-01' + (i * 2)::INTEGER AS joined_on
    FROM range(1, 401) AS t(i)
) TO 'sellers.csv' (HEADER, DELIMITER ',');
