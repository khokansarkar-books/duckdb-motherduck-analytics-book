-- Mastering DuckDB and MotherDuck, Section 9.2 Incremental loads and slowly changing dimensions
-- Listing 4 of 5 in this section, as printed in the book.

BEGIN TRANSACTION;

UPDATE marts.dim_sellers AS d
SET valid_to = current_date, is_current = false
FROM staging.sellers AS s
WHERE d.seller_id = s.seller_id
  AND d.is_current
  AND (d.seller_name, d.country) IS DISTINCT FROM (s.seller_name, s.country);

INSERT INTO marts.dim_sellers
SELECT s.seller_id, s.seller_name, s.country,
       current_date AS valid_from, NULL AS valid_to, true AS is_current
FROM staging.sellers AS s
LEFT JOIN marts.dim_sellers AS d
       ON d.seller_id = s.seller_id AND d.is_current
WHERE d.seller_id IS NULL;      -- new sellers, and sellers whose row was just closed

COMMIT;
