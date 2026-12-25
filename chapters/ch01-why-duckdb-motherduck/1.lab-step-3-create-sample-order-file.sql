-- Mastering DuckDB and MotherDuck, Section 1 Hands-on lab
-- Listing 4 of 5 in this lab, as printed in the book.

COPY (
    SELECT
        i AS order_id,
        1 + (i % 400) AS seller_id,
        DATE '2026-01-01' + (i % 365)::INTEGER AS order_date,
        round(5 + random() * 95, 2) AS total_amount
    FROM range(1, 1000001) AS t(i)
) TO 'orders.parquet' (FORMAT parquet);
