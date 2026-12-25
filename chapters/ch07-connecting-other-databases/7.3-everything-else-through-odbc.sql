-- Mastering DuckDB and MotherDuck, Section 7.3 Everything else through ODBC
-- Listing 1 of 1 in this section, as printed in the book.
-- Needs: an ODBC driver.

LOAD odbc;

SET VARIABLE conn = odbc_connect(
    'Driver={ODBC Driver 18 for SQL Server};Server=erp.marigold.internal;Database=finance;',
    'reporting_user', 'password_here');

FROM odbc_query(getvariable('conn'),
    'SELECT invoice_id, seller_id, amount FROM dbo.invoices WHERE paid = 0');
