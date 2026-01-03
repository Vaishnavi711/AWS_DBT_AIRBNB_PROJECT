{% set configs = [
    {
        "table": "AIRBNB.gold.obt",
        "columns": "gold_obt.booking_id,gold_obt.listing_id,gold_obt.host_id,gold_obt.service_fee,gold_obt.cleaning_fee,gold_obt.accommodates,gold_obt.price_per_night,gold_obt.response_rate",
        "alias": "gold_obt"
    },
    {
        "table": "AIRBNB.gold.dim_LISTINGS",
        "columns": "
            
        ",
        "alias": "dim_listings",
        "join_condition": "gold_obt.listing_id = dim_listings.listing_id"
    },
    {
        "table": "AIRBNB.gold.dim_HOSTS",
        "columns": "
            
        ",
        "alias": "dim_hosts",
        "join_condition": "gold_obt.host_id = dim_hosts.host_id"
    }
] %}


select

    {{ configs[0].columns }}

from
{% for con in configs %}
    {% if loop.first %}
        {{ con.table }} as {{ con.alias }}
    {% else %}
        left join {{ con.table }} as {{ con.alias }}
            on {{ con.join_condition }}
    {% endif %}
{% endfor %}
