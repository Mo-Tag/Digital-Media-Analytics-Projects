-- 7th step: Changes over time (Trends)
-- Find total posts per month and per year.
-- Find total users per month and per year.
-- Find total likes, total shares and total comments per month and per year.
Select
		FORMAT(DATETRUNC(month, [timestamp]), 'MMM yy') as post_month,
		COUNT(distinct post_id) as TotalPosts,
		COUNT(distinct user_id) as TotalUsers,
		SUM(likes_count) as TotalLikes,
		SUM(shares_count) as TotalShares,
		SUM(comments_count) as TotalComments
From [SM engagement database]
Where [timestamp] IS NOT NULL
Group by DATETRUNC(month, [timestamp])
Order by DATETRUNC(month, [timestamp])

Select
		YEAR([timestamp]) as post_year,
		COUNT(distinct post_id) as TotalPosts,
		COUNT(distinct user_id) as TotalUsers,
		SUM(likes_count) as TotalLikes,
		SUM(shares_count) as TotalShares,
		SUM(comments_count) as TotalComments
From [SM engagement database]
Where [timestamp] IS NOT NULL
Group by YEAR([timestamp])
Order by YEAR([timestamp])