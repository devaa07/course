select * from {{ ref('fct_reviews') }}
join {{ ref('dim_listings_cleaned') }} using (listing_id)  
where fct_reviews.review_date < dim_listings_cleaned.created_at