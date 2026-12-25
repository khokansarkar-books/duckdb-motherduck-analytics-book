-- Mastering DuckDB and MotherDuck, Section 5.5 GEOMETRY and the spatial extension
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: the spatial extension.

SELECT s.seller_id, z.zone_name
FROM sellers_geo AS s
JOIN delivery_zones AS z
  ON s.location && z.area                -- fast bounding-box check
 AND ST_Contains(z.area, s.location);    -- exact test
