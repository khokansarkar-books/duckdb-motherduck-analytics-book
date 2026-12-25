-- Mastering DuckDB and MotherDuck, Section 5.4 VARIANT and shredded storage
-- Listing 1 of 2 in this section, as printed in the book.

CREATE TABLE events (id INTEGER, data VARIANT);

INSERT INTO events VALUES
    (1, 42::VARIANT),
    (2, 'hello'::VARIANT),
    (3, {'type': 'cart', 'qty': 2}::VARIANT);

SELECT id, data, variant_typeof(data) AS vtype
FROM events;
