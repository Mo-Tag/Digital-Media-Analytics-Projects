-- 11th step: Data segmentation; Grouping the data based on a specific range
-- Segment brand names into comments range and count how many brand name fill into each segment.
WITH brand_seg AS
(
SELECT	brand_name,
		SUM(comments_count) AS total_comments,
		CASE	WHEN SUM(comments_count) > 610000 THEN 'High'
				WHEN SUM(comments_count) between 590000 AND 610000 THEN 'Medium'
				ELSE 'Low'
		END comments_range
FROM [SM engagement database]
GROUP BY brand_name
)

SELECT	comments_range,
		COUNT(brand_name) as total_brands
FROM brand_seg
GROUP BY comments_range
ORDER BY COUNT(brand_name) DESC