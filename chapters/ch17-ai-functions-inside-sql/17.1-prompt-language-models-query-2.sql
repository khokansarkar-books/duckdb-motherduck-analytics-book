-- Mastering DuckDB and MotherDuck, Section 17.1 prompt(): language models in a query
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account.

SELECT review_id,
       prompt(body, struct := {topic: 'VARCHAR', sentiment: 'VARCHAR', damaged: 'BOOLEAN'},
              struct_descr := {topic: 'main subject: plant health, packaging, delivery or seller',
                               sentiment: 'positive, neutral or negative',
                               damaged: 'true if the item arrived damaged'}) AS facts
FROM marigold_cloud.main.reviews;
