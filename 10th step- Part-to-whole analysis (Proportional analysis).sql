-- 10th step: Part-to-whole analysis (Proportional analysis)
-- Analyse how an individual part performes compared to the overall performance.
-- Which campaign contributes the most to the impressions?

WITH imp_by_campaign AS
(
Select	campaign_name,
		SUM(impressions) as total_imp
From [SM engagement database]
Group by campaign_name
)

Select	campaign_name,
		total_imp,
		SUM(total_imp) OVER() as overall_imp,
		CONCAT(ROUND((CAST(total_imp AS FLOAT) / SUM(total_imp) OVER()) * 100, 2), '%') as imp_percent
From imp_by_campaign
order by total_imp DESC