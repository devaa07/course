{{
    config(
        materialized = 'view'
    )
}}

WITH dim_listings_cleaned as (
    select * from {{ ref('src_listings') }}
)

select 
    listing_id,
    listing_name,
    listing_url,
    room_type,
    case 
        when minimum_nights = 0 then 1 
        else minimum_nights 
    end as minimum_nights,
    host_id,
    replace(price_str,'$','') :: number as price,
    created_at,
    updated_at
from dim_listings_cleaned