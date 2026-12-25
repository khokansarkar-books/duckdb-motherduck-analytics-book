-- Mastering DuckDB and MotherDuck, Section 4 Hands-on lab
-- Listing 2 of 6 in this lab, as printed in the book.

SELECT status, round(sum(COLUMNS('.*_amount')), 2)
FROM order_lines
GROUP BY ALL
ORDER BY ALL;
