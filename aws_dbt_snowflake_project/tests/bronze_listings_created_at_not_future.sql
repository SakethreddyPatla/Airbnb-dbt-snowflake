select
    listing_id,
    created_at
from {{ ref('bronze_listings') }}
where created_at > current_timestamp()