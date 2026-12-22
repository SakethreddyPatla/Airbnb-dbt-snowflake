select
    listing_id,
    accommodates
from {{ ref('bronze_listings') }}
where accommodates < 1