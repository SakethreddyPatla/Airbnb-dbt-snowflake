select
    booking_id,
    service_fee
from {{ ref('bronze_bookings') }}
where service_fee is not null
  and service_fee < 0