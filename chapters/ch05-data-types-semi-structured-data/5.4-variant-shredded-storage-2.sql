-- Mastering DuckDB and MotherDuck, Section 5.4 VARIANT and shredded storage
-- Listing 2 of 2 in this section, as printed in the book.

SELECT data.type, variant_extract(data, 'qty')::INTEGER AS qty
FROM events
WHERE id = 3;
