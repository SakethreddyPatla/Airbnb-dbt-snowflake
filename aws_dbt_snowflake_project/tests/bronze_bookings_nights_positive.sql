select
    booking_id,
    nights_booked
from {{ ref('bronze_bookings') }}
where nights_booked <= 0