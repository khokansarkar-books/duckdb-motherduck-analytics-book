// Mastering DuckDB and MotherDuck, Section 2.4 DuckDB from Python and Node.js
// Listing 4 of 4 in this section, as printed in the book.

import { DuckDBInstance } from '@duckdb/node-api';

const instance = await DuckDBInstance.create('marigold.duckdb');
const connection = await instance.connect();

const reader = await connection.runAndReadAll(
  "SELECT seller_id, count(*) AS orders FROM 'orders.parquet' GROUP BY ALL LIMIT 5"
);
console.log(reader.getRowObjects());
