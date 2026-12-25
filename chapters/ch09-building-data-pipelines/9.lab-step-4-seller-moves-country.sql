-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 4 of 8 in this lab, as printed in the book.

UPDATE main.sellers SET country = 'GB' WHERE seller_id = 42;
SET VARIABLE load_date = DATE '2026-12-01';

BEGIN TRANSACTION;
UPDATE marts.dim_sellers AS d
SET valid_to = getvariable('load_date'), is_current = false
FROM staging.sellers AS s
WHERE d.seller_id = s.seller_id AND d.is_current
  AND (d.seller_name, d.country) IS DISTINCT FROM (s.seller_name, s.country);

INSERT INTO marts.dim_sellers
SELECT s.seller_id, s.seller_name, s.country, getvariable('load_date'), NULL, true
FROM staging.sellers AS s
LEFT JOIN marts.dim_sellers AS d ON d.seller_id = s.seller_id AND d.is_current
WHERE d.seller_id IS NULL;
COMMIT;

FROM marts.dim_sellers WHERE seller_id = 42 ORDER BY valid_from;
