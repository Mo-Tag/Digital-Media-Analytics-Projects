-- 12th step: Reporting
/*
==================================================================
Brand Report
==================================================================
Purpose:
    - This report consolidates key brand metrics and behaviors
Highlights:
    1. Gathers essential fields such as brand name, platform, and engagement metrics.
    2. Segments brands into categories (High, Medium, Low) in terms of receiving impressions.
    3. Aggregates brand-level metrics:
        - total posts
        - total users
        - total engagement (impressions, likes, comments, shares)
        - lifespan (in months)
    4. Calculates valuable KPIs:
        - recency (months since last post)
        - average impressions
        - average monthly impressions
*/
CREATE VIEW brand_report AS 
WITH base_query AS (
/* 1) Base query: Retrieve core columns from the table */
SELECT  post_id,
        [user_id],
        brand_name,
        [platform],
        [timestamp],
        likes_count,
        shares_count,
        comments_count,
        impressions
From [SM engagement database]
WHERE [timestamp] IS NOT NULL
)
, brand_aggregation as (
/* 2) Aggregations: Summarise key metrics at brand level */
SELECT  brand_name,
        [platform],
        COUNT(distinct post_id) as total_posts,
        COUNT(distinct [user_id]) as total_users,
        SUM(likes_count) as total_likes,
        SUM(shares_count) as total_shares,
        SUM(comments_count) as total_comments,
        SUM(impressions) as total_imp,
        DATEDIFF(month, MIN([timestamp]), MAX([timestamp])) as life_span,
        MAX([timestamp]) as last_post
FROM base_query
GROUP BY    brand_name,
            [platform])

/* 3) Final query: Combine all the results into one output*/
SELECT  brand_name,
        [platform],
        total_posts,
        total_users,
        total_likes,
        total_shares,
        total_comments,
        total_imp,
        CASE	WHEN total_imp > 13000000 THEN 'High'
				WHEN total_imp between 11000000 AND 13000000 THEN 'Medium'
				ELSE 'Low'
		END imp_range,

-- recency (months since last post)
        DATEDIFF(month, last_post, GETDATE()) as recency,

-- average monthly posts
CASE    WHEN life_span = 0 THEN total_posts
        ELSE total_posts/life_span
        END avg_monthly_post,

-- average monthly impressions
CASE    WHEN life_span = 0 THEN total_imp
        ELSE total_imp/life_span
        END avg_monthly_imp
FROM brand_aggregation