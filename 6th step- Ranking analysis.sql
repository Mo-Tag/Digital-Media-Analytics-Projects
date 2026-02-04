-- 6th step: Ranking analysis; To identify ‘top N performers’ or ‘bottom N performers’
-- Which 5 brand names have received the highest likes?
Select *
From (
	Select
		product_name,
		sum(likes_count) as TotalLikes,
		row_number() over(order by sum(likes_count) DESC) as LikesPerProductRank
	From [SM engagement database]
	Group by product_name)t
Where LikesPerProductRank < 6

-- Which 3 weekdays product the lowest posts?
Select *
From(
	Select	day_of_week,
			Count(post_id) as PostNumber,
			row_number() Over(order by Count(post_id)) as PostNumberRank
	From [SM engagement database]
	Group by day_of_week)t
Where PostNumberRank <=3

-- Which 5 product names product highest impressions?
Select *
From (
	Select	product_name,
			SUM(impressions) as TotalImpressions,
			row_number() over(order by SUM(impressions) DESC) as ProductImpressionRank
	From [SM engagement database]
	Group by product_name)t
Where ProductImpressionRank <= 5;

-- Which 5 campaigns products the highest shares?
Select *
From(
	Select	campaign_name,
		Sum(shares_count) as TotalShares,
		row_number() Over(order by Sum(shares_count) DESC) as CampaignRankByShares
	From [SM engagement database]
	Group by campaign_name)t
Where CampaignRankByShares <=5;

-- Which 3 locations have the most users?
Select *
From(
	Select	[location],
			Count(distinct user_id) as TotalUsers,
			row_number() Over(order by Count(distinct user_id) DESC) as LocationRankbyUsers
	From [SM engagement database]
	Group by [location])t
Where LocationRankbyUsers <=3;