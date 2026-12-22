select
    booking_id,
    booking_amount
from {{ ref('bronze_bookings') }}
where booking_amount < 0