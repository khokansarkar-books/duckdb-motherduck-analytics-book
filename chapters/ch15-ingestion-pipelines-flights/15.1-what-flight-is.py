# Mastering DuckDB and MotherDuck, Section 15.1 What a Flight is
# Listing 1 of 1 in this section, as printed in the book.
# Needs: a MotherDuck account; cloud object storage and credentials.

import duckdb

def main():
    con = duckdb.connect("md:")      # MotherDuck injects the access token
    con.execute("""
        INSERT INTO marigold_cloud.raw.partner_settlements
        FROM read_parquet('s3://partner-drop/settlements/today.parquet')
    """)

if __name__ == "__main__":
    main()
