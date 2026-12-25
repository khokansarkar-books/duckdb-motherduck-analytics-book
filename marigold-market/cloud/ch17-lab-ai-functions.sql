-- Chapter 17 hands-on lab: AI Functions Inside SQL
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account (a free account is enough for most steps) and the
-- marigold.duckdb database from the local labs. Run each step by hand in the DuckDB CLI.
-- Replace any <placeholders> first. Not tested by run_all.py (needs a cloud account).


-- Step 1. Create the reviews.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE marigold_cloud.main.reviews (review_id INTEGER NOT NULL, product VARCHAR, body VARCHAR);
INSERT INTO marigold_cloud.main.reviews VALUES
(101, 'Echeveria trio', 'Two of the three pots arrived cracked and soil was everywhere in the box.'),
(102, 'Monstera deliciosa', 'Huge healthy leaves, already putting out a new one. Love it!'),
(103, 'Snake plant', 'Took eleven days to arrive. The seller never answered my messages.'),
(104, 'Fiddle leaf fig', 'Dropped half its leaves in the first week, probably shock from shipping.'),
(105, 'Echeveria trio', 'Beautiful colours and very well packed in paper. Would buy again.'),
(106, 'Pothos', 'Fast delivery and the plant is bigger than in the photos.'),
(107, 'Jade plant', 'The terracotta pot was in pieces, but the plant itself survived.'),
(108, 'Monstera deliciosa', 'Leaves had brown spots and the soil smelled of mould.'),
(109, 'Aloe vera', 'Good plant, but the tracking link never worked.'),
(110, 'Snake plant', 'Perfect condition, arrived in two days, great value.'),
(111, 'Peace lily', 'Seller sent a smaller plant than advertised and refused a refund.'),
(112, 'Haworthia', 'Tiny succulent, well wrapped, arrived safe and happy.');


-- Step 2. Extract structured facts.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE marigold_cloud.main.review_facts AS
SELECT review_id,
       prompt(body, struct := {topic: 'VARCHAR', sentiment: 'VARCHAR', damaged: 'BOOLEAN'},
              struct_descr := {topic: 'one of: plant health, packaging, delivery, seller',
                               sentiment: 'one of: positive, neutral, negative',
                               damaged: 'true if the pot or plant arrived damaged'}) AS facts
FROM marigold_cloud.main.reviews;

SELECT facts.topic, count(*) AS reviews, count(*) FILTER (WHERE facts.damaged) AS damaged
FROM marigold_cloud.main.review_facts
GROUP BY ALL;


-- Step 3. Classify with probabilities.
-- ------------------------------------------------------------
SELECT review_id,
       round(prompt_jev(body, 'Does the customer report a problem with the seller?'), 2) AS p_seller_issue,
       prompt_jev(body, 'How satisfied is the customer?',
                  score := ['very unhappy', 'unhappy', 'neutral', 'happy', 'very happy']).score AS satisfaction
FROM marigold_cloud.main.reviews
ORDER BY p_seller_issue DESC;


-- Step 4. Embed and search by meaning.
-- ------------------------------------------------------------
ALTER TABLE marigold_cloud.main.reviews ADD COLUMN emb FLOAT[512];
UPDATE marigold_cloud.main.reviews SET emb = embedding(body);

WITH q AS (SELECT embedding('my order was not packed well and things broke') AS v)
SELECT r.review_id, r.body, round(array_cosine_similarity(r.emb, q.v), 3) AS similarity
FROM marigold_cloud.main.reviews AS r, q
ORDER BY similarity DESC LIMIT 3;


-- Step 6. Try keyword search locally.
-- ------------------------------------------------------------
ATTACH 'md:';
CREATE TABLE reviews AS SELECT review_id, product, body FROM marigold_cloud.main.reviews;
INSTALL fts; LOAD fts;
PRAGMA create_fts_index('reviews', 'review_id', 'product', 'body');
SELECT review_id, product, score
FROM (SELECT *, fts_main_reviews.match_bm25(review_id, 'monstera') AS score FROM reviews)
WHERE score IS NOT NULL ORDER BY score DESC;

