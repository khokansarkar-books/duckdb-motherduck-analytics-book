-- Mastering DuckDB and MotherDuck, Section 9.3 Data quality: constraints, triggers and checks
-- Listing 1 of 3 in this section, as printed in the book.

CREATE TABLE staging.orders (
    order_id     BIGINT PRIMARY KEY,
    seller_id    INTEGER NOT NULL,
    order_date   DATE NOT NULL,
    total_amount DECIMAL(10, 2) CHECK (total_amount >= 0),
    status       VARCHAR DEFAULT 'paid'
);
