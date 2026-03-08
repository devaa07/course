WITH src_reviews as (
    select * from {{source('airbnb','reviews')}}
)

select 
    listing_id,
    date as review_date,
    reviewer_name,
    comments as review_text
from src_reviews