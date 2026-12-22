select
    host_id,
    response_rate
from {{ ref('bronze_hosts') }}
where response_rate is not null
  and not (response_rate between 0 and 100)