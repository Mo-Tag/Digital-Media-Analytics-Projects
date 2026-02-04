-- 9th step: Performance analysis
-- Analyse the yearly performance of platforms by comparing each platform's impression to both its average impression and the previous year's impression.

With yearly_platform_impression AS (
Select	year([timestamp]) AS post_year,
		[platform],
		SUM(impressions) AS TotalImpression
From [SM engagement database]
Where [timestamp] IS NOT NULL
Group by year([timestamp]), [platform]
)

Select	post_year,
		[platform],
		TotalImpression,
		AVG(TotalImpression) OVER(partition by [platform]) AS AvgImpressions,
		TotalImpression - AVG(TotalImpression) OVER(partition by [platform]) AS ImpressionsDiff,
		CASE	WHEN TotalImpression - AVG(TotalImpression) OVER(partition by [platform]) > 0 THEN 'Above average'
				WHEN TotalImpression - AVG(TotalImpression) OVER(partition by [platform]) < 0 THEN 'Below average'
				ELSE 'Average'
		END Avg_change,
		lag(TotalImpression) OVER(Partition by [platform] Order by post_year) AS py_impression,
		TotalImpression - lag(TotalImpression) OVER(Partition by [platform] Order by post_year) AS Diff_py,
		CASE	WHEN TotalImpression - lag(TotalImpression) OVER(Partition by [platform] Order by post_year) > 0 THEN 'Increase'
				WHEN TotalImpression - lag(TotalImpression) OVER(Partition by [platform] Order by post_year) < 0 THEN 'Decrease'
				ELSE 'No change'
		END py_change
From yearly_platform_impression
Order by [platform], post_year