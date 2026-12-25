-- Mastering DuckDB and MotherDuck, Section 4.7 Reusable logic: macros, variables and data-modifying CTEs
-- Listing 2 of 4 in this section, as printed in the book.

CREATE MACRO seller_orders(sid, since := DATE '2026-01-01') AS TABLE
    FROM orders_tbl
    WHERE seller_id = sid AND order_date >= since;

FROM seller_orders(7, since := DATE '2026-11-01');
