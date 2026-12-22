select
    booking_id,
    created_at
from {{ ref('bronze_bookings') }}
where created_at > current_timestamp()