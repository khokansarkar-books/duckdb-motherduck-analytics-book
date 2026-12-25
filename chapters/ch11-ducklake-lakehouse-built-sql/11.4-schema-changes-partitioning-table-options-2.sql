-- Mastering DuckDB and MotherDuck, Section 11.4 Schema changes, partitioning and table options
-- Listing 2 of 2 in this section, as printed in the book.

ALTER TABLE lake.orders SET PARTITIONED BY (year(order_date), month(order_date));
