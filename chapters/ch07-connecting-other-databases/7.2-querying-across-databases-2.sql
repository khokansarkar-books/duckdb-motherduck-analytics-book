-- Mastering DuckDB and MotherDuck, Section 7.2 Querying across databases
-- Listing 2 of 4 in this section, as printed in the book.
-- Needs: a PostgreSQL server.

FROM postgres_query('pg', $$
    SELECT seller_id, sum(units_in_stock) AS units
    FROM inventory
    WHERE updated_at > now() - interval '1 day'
    GROUP BY seller_id
$$);
