-- 4th step; Measures exploration
-- Generate a report that shows all key metrics of the data
Select 'Total Nr. posts' as Measure_Name, COUNT(distinct post_id) AS MeasureValue FROM [SM engagement database]
UNION ALL
Select 'Total Nr. users', Count(distinct user_id) from [SM engagement database]
UNION ALL
Select 'Avg text length', AVG(LEN(text_content)) from [SM engagement database]
Union all
SELECT 'Avg likes', AVG(likes_count) FROM [SM engagement database]
UNION ALL
Select 'Avg comments', AVG(comments_count) FROM [SM engagement database]
UNION ALL
Select 'Avg shares', AVG(shares_count) FROM [SM engagement database]
UNION ALL
Select 'Avg impressions', AVG(impressions) FROM [SM engagement database]
