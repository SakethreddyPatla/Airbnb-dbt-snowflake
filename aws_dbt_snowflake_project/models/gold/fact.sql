{% set configs = [
    {
        "table": "AIRBNB.GOLD.OBT",
        "columns": "gold_obt.booking_id, 
                    gold_obt.listing_id, 
                    gold_obt.host_id,
                    gold_obt.total_booking_amount,
                    gold_obt.service_fee, 
                    gold_obt.cleaning_fee, 
                    gold_obt.accommodates, 
                    gold_obt.bedrooms, 
                    gold_obt.bathrooms, 
                    gold_obt.price_per_night, 
                    gold_obt.response_rate",
        "alias": "gold_obt"
    },
    {
        "table": "AIRBNB.GOLD.DIM_LISTINGS",
        "columns": "",
        "alias": "dim_listings",
        "join_condition": "gold_obt.listing_id = dim_listings.listing_id"
    },
    {
        "table": "AIRBNB.GOLD.dim_hosts",
        "columns": "",
        "alias": "dim_hosts",
        "join_condition": "gold_obt.host_id = dim_hosts.host_id"
    }
] %}

select
    {% for config in configs %}
        {{ config['columns'] }}
    {% endfor %}
from {{ configs[0].table }} as {{ configs[0].alias }}
{% for config in configs[1:] %}
    left join {{ config['table'] }} as {{ config['alias'] }}
    on {{ config['join_condition'] }}
{% endfor %}