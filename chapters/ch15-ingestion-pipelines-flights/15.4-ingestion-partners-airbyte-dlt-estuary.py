# Mastering DuckDB and MotherDuck, Section 15.4 Ingestion partners: Airbyte, dlt and Estuary
# Listing 1 of 1 in this section, as printed in the book.
# Needs: a MotherDuck account; the spatial extension.

import dlt
from dlt.sources.rest_api import rest_api_source

source = rest_api_source({
    "client": {"base_url": "https://api.frankfurter.dev/v1/"},
    "resources": [{"name": "latest", "endpoint": {"path": "latest"}}],
})
pipeline = dlt.pipeline(pipeline_name="fx", destination="motherduck", dataset_name="raw_fx")
print(pipeline.run(source))
