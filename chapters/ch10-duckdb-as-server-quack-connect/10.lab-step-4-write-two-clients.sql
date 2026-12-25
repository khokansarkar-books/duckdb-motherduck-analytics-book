-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 4 of 8 in this lab, as printed in the book.

CREATE TABLE mg.main.app_events (
    service VARCHAR, event VARCHAR, event_at TIMESTAMP DEFAULT now()
);
INSERT INTO mg.main.app_events (service, event)
SELECT 'checkout', 'order_placed' FROM range(1000);
