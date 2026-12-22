select
    listing_id,
    price_per_night
from {{ ref('bronze_listings') }}
where price_per_night <= 0