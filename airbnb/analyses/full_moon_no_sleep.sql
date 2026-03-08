WITH fullmoon_reviews AS (
    SELECT * FROM {{ ref('marts_fullmoon') }}
)
SELECT
    is_full_moon,
    comments as review_sentiment,
    COUNT(*) as reviews
FROM
    fullmoon_reviews
GROUP BY
    is_full_moon,
    comments
ORDER BY
    is_full_moon,
    review_sentiment