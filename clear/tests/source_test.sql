
    {{
      config(
        severity = 'warn',
        )
    }}




select  1 from 
{{
    source('staging','bookings')
}}
where 
booking_amount < 200

Vaishnavi711  AWS_DBT_AIRBNB_PROJECT
