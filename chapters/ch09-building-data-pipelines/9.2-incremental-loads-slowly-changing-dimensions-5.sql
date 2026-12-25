-- Mastering DuckDB and MotherDuck, Section 9.2 Incremental loads and slowly changing dimensions
-- Listing 5 of 5 in this section, as printed in the book.

SELECT o.order_id, o.order_date, d.country
FROM staging.orders AS o
ASOF JOIN marts.dim_sellers AS d
    ON o.seller_id = d.seller_id AND o.order_date >= d.valid_from;
