-- Mastering DuckDB and MotherDuck, Section 12.3 REST catalogs: attach, then read and write
-- Listing 1 of 4 in this section, as printed in the book.
-- Needs: the iceberg extension.

CREATE SECRET partner_catalog (
    TYPE iceberg,
    CLIENT_ID 'marigold-reader',
    CLIENT_SECRET 'paste-from-your-secret-store',
    OAUTH2_SERVER_URI 'https://catalog.partner.example/v1/oauth/tokens'
);

ATTACH 'settlements_warehouse' AS partner (
    TYPE iceberg,
    SECRET partner_catalog,
    URI 'https://catalog.partner.example'
);

SHOW ALL TABLES;
FROM partner.finance.settlements LIMIT 10;
