// Mastering DuckDB and MotherDuck, Section 16.5 Embedded analytics with DuckDB-Wasm
// Listing 1 of 1 in this section, as printed in the book.
// Needs: a MotherDuck account.

import { MDConnection } from '@motherduck/wasm-client';

const conn = MDConnection.create({ mdToken: tokenFromYourBackend });
const result = await conn.evaluateQuery(
  'SELECT order_date, revenue FROM marigold_cloud.marts.v_seller_daily ORDER BY order_date'
);
