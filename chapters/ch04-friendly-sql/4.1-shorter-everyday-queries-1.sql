-- Mastering DuckDB and MotherDuck, Section 4.1 Shorter everyday queries
-- Listing 1 of 3 in this section, as printed in the book.

FROM sellers;
FROM sellers WHERE country = 'IN' LIMIT 5;
FROM orders_tbl SELECT seller_id, total_amount WHERE total_amount > 99;
