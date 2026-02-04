-- 3rd step: Date Exploration
-- Explore the date of the first and last post.
-- Explore how many months of posts are available.

Select
	MIN([timestamp]) as first_order_date,
	MAX([timestamp]) as last_order_date,
	DATEDIFF(month, MIN([timestamp]), MAX([timestamp])) as post_month_range
From [SM engagement database]