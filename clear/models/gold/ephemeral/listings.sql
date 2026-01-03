{{ 
  config(
    materialized = 'ephemeral',
    )
}}

with listings as
(
    select listing_id,
    property_type,room_type,city,country,listing_created_at ,price_per_night_tag from {{  ref('obt') }} 
)
select * from listings