-- Mastering DuckDB and MotherDuck, Section 5 Hands-on lab
-- Listing 4 of 7 in this lab, as printed in the book.

SELECT tag,
       count(*) AS products,
       round(avg(size.height), 1) AS avg_height_cm
FROM (SELECT unnest(tags) AS tag, size FROM products)
GROUP BY ALL
ORDER BY products DESC;

SELECT care.light AS light, count(*) FROM products GROUP BY ALL;
