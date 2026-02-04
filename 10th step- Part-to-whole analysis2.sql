-- 10th step: Part-to-whole analysis (Proportional analysis)
-- Which brand contributes the most to the likes?
WITH like_by_brand AS
(
Select	brand_name,
		SUM(likes_count) as total_like
From [SM engagement database]
Group by brand_name
)

Select	brand_name,
		total_like,
		SUM(total_like) OVER() as overall_like,
		CONCAT(ROUND((CAST(total_like AS FLOAT) / SUM(total_like) OVER()) * 100, 2), '%') as like_percent
From like_by_brand
Order by total_like DESC