-- Mastering DuckDB and MotherDuck, Section 9.3 Data quality: constraints, triggers and checks
-- Listing 3 of 3 in this section, as printed in the book.

SELECT CASE WHEN count(*) > 0
            THEN error(count(*) || ' orders have an unknown seller')
       END
FROM staging.orders AS o
ANTI JOIN staging.sellers AS s USING (seller_id);
