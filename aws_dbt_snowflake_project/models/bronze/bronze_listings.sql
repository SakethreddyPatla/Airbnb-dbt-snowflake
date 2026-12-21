{{
    config(
        materialized='incremental',
        unique_key='LISTING_ID',
        incremental_strategy='merge',
        on_schema_change='append_new_columns'
    )
}}
select
    *
from {{ source('staging', 'listings') }}
{% if is_incremental() %}
    where CREATED_AT > (
        select coalesce(max(CREATED_AT), '1900-01-01')
        from {{ this }}
    )
{% endif %}