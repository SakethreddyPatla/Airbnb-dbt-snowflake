select
    host_id,
    host_since
from {{ ref('bronze_hosts') }}
where host_since > current_date()