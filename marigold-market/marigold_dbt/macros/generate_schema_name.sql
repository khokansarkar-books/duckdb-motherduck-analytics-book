-- Use the schema names as written (staging, marts) instead of dbt's default
-- "<target schema>_<custom schema>", so the models land in the layers of Section 9.1.
{% macro generate_schema_name(custom_schema_name, node) -%}
    {{ custom_schema_name if custom_schema_name else target.schema }}
{%- endmacro %}
