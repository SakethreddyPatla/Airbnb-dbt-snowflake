select
    listing_id,
    bedrooms
from {{ ref('bronze_listings') }}
where bedrooms is not null
  and bedrooms < 0