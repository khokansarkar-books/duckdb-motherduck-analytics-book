-- Mastering DuckDB and MotherDuck, Section 5 Hands-on lab
-- Listing 7 of 7 in this lab, as printed in the book.
-- Needs: the spatial extension.

INSTALL spatial;
LOAD spatial;

CREATE OR REPLACE TABLE sellers_geo AS
SELECT seller_id,
       ST_Point(72.805 + (seller_id / 400.0) * 0.187,
                19.005 + ((seller_id * 7) % 20) * 0.009) AS location  -- longitude, latitude
FROM sellers
WHERE country = 'IN';

CREATE OR REPLACE TABLE delivery_zones AS
SELECT * FROM (VALUES
    ('West',  ST_GeomFromText('POLYGON((72.80 19.00, 72.90 19.00, 72.90 19.10, 72.80 19.10, 72.80 19.00))')),
    ('East',  ST_GeomFromText('POLYGON((72.90 19.00, 73.00 19.00, 73.00 19.10, 72.90 19.10, 72.90 19.00))'))
) AS t(zone_name, area);

SELECT coalesce(z.zone_name, 'outside') AS zone, count(*) AS sellers
FROM sellers_geo AS s
LEFT JOIN delivery_zones AS z
  ON s.location && z.area AND ST_Contains(z.area, s.location)
GROUP BY ALL
ORDER BY zone;
