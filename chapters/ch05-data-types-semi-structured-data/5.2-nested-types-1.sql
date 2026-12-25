-- Mastering DuckDB and MotherDuck, Section 5.2 Nested types
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: the spatial extension.

SELECT name,
       tags[1]               AS first_tag,     -- list element, from 1
       len(tags)             AS tag_count,
       size.height           AS height_cm,     -- struct field with a dot
       care['light']         AS light_needs,   -- map lookup by key
       list_contains(tags, 'indoor') AS is_indoor
FROM products;
