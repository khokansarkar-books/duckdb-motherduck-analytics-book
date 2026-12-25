-- Mastering DuckDB and MotherDuck, Section 17 Hands-on lab
-- Listing 2 of 5 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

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
