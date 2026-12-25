-- Mastering DuckDB and MotherDuck, Section 5 Hands-on lab
-- Listing 1 of 7 in this lab, as printed in the book.

COPY (
    SELECT
        i AS product_id,
        ['Snake plant', 'Fern', 'Cactus', 'Monstera', 'Peace lily'][1 + i % 5] || ' ' || i AS name,
        CASE WHEN i % 2 = 0 THEN ['indoor', 'low-light'] ELSE ['outdoor'] END AS tags,
        {'height': 20 + i % 80, 'pot': 10 + i % 20} AS size,
        MAP {'light': ['shade', 'sun', 'partial'][1 + i % 3]} AS care
    FROM range(1, 1001) AS t(i)
) TO 'products.json' (FORMAT json);
