-- Mastering DuckDB and MotherDuck, Section 4.3 Reshaping with PIVOT and UNPIVOT
-- Listing 2 of 2 in this section, as printed in the book.

UNPIVOT seller_months
ON COLUMNS(* EXCLUDE (seller_id))
INTO
    NAME month
    VALUE revenue;
