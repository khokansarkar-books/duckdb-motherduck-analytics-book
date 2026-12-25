-- Mastering DuckDB and MotherDuck, Section 17 Hands-on lab
-- Listing 1 of 5 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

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
