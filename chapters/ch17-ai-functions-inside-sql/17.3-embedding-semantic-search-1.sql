-- Mastering DuckDB and MotherDuck, Section 17.3 embedding() and semantic search
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account.

ALTER TABLE marigold_cloud.main.reviews ADD COLUMN emb FLOAT[512];
UPDATE marigold_cloud.main.reviews SET emb = embedding(body) WHERE emb IS NULL;
