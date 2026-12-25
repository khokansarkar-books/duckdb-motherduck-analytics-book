# Mastering DuckDB and MotherDuck, Section 20.6 Operations as code
# Listing 1 of 2 in this section, as printed in the book.
# Needs: a MotherDuck account.

terraform {
  required_providers {
    motherduck = { source = "motherduckdb/motherduck" }
  }
}

provider "motherduck" {}

resource "motherduck_database" "marigold_cloud" {
  name = "marigold_cloud"
}
