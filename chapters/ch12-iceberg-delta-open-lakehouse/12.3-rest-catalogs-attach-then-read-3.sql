-- Mastering DuckDB and MotherDuck, Section 12.3 REST catalogs: attach, then read and write
-- Listing 3 of 4 in this section, as printed in the book.

MERGE INTO partner.marigold.payouts AS p
USING corrections AS c
  ON p.seller_id = c.seller_id AND p.payout_date = c.payout_date
WHEN MATCHED THEN UPDATE SET amount = c.amount
WHEN NOT MATCHED THEN INSERT VALUES (c.seller_id, c.payout_date, c.amount);
