-- 8th step: Cumulative analysis
-- Calculate the total posts per month + the running total of posts over time.
-- Calculate the average impressions per month + the running total of impressions over time, moving average impressions.
Select
		PostDate,
		TotalPosts,
		AvgImpressions,
		SUM(TotalPosts) Over(order by PostDate) as running_total_posts,
		AVG(AvgImpressions) Over(Order by PostDate) as moving_avg_impressions
From
	(
	Select
		DATETRUNC(Month, [timestamp]) as PostDate,
		COUNT(post_id) as TotalPosts,
		AVG(impressions) as AvgImpressions
	From [SM engagement database]
	Where [timestamp] IS NOT NULL
	Group by DATETRUNC(Month, [timestamp])
	)t