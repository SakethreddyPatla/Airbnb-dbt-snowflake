{% set nights_booked = [1,2,3] %}
{% set flag = 2 %}

select * from {{ ref('bronze_bookings') }}
{% if flag == 1 %}
    where nights_booked in ({{ nights_booked | join(',') }})
{% else %}
    where nights_booked not in ({{ nights_booked | join(',') }})
{% endif %} 