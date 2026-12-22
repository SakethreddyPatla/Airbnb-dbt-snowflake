{{
    config(
        materialized='ephemeral'
    )
}}
with listings as (
    select 
        listing_id,
        property_type,
        room_type,
        city,
        country,
        price_per_night_tag,
        created_at
    from {{ ref('silver_listings') }}
)
select * from listings