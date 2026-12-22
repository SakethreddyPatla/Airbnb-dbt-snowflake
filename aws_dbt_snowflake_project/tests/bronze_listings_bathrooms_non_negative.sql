select
    listing_id,
    bathrooms
from {{ ref('bronze_listings') }}
where bathrooms is not null
  and bathrooms < 0