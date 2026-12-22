select
    booking_id,
    cleaning_fee
from {{ ref('bronze_bookings') }}
where cleaning_fee is not null
  and cleaning_fee < 0