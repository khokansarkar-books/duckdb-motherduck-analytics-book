-- Mastering DuckDB and MotherDuck, Section 17.4 Vector indexes with HNSW
-- Listing 1 of 1 in this section, as printed in the book.

INSTALL vss; LOAD vss;
CREATE INDEX reviews_emb_idx ON reviews USING HNSW (emb) WITH (metric = 'cosine');

SELECT review_id, body
FROM reviews
ORDER BY array_cosine_distance(emb, $query_vector::FLOAT[512])
LIMIT 5;
