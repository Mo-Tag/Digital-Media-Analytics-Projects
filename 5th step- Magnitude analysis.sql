-- 5th step: Magnitude analysis
-- Find total posts by weekdays
Select day_of_week, Count(post_id) As TotalNrPosts
From [SM engagement database]
Group by day_of_week
Order by TotalNrPosts DESC

-- Find total posts by language
Select language, Count(post_id) as TotalNrPosts
From [SM engagement database]
Group by language
Order by TotalNrPosts DESC

-- find total posts by platform
Select platform, Count(post_id) as TotalNrPosts
From [SM engagement database]
Group by platform
Order by TotalNrPosts DESC

-- Find avg likes by campaign name
Select campaign_name, AVG(likes_count) As AvgLikes
From [SM engagement database]
Group by campaign_name
Order by AvgLikes DESC

-- Find avg text content length by platform
Select platform, AVG(len(text_content)) as TextLength
From [SM engagement database]
Group by platform
Order by TextLength DESC

-- Find avg comments by sentiment label
Select sentiment_label, AVG(comments_count) as AvgComments
From [SM engagement database]
Group by sentiment_label
Order by AvgComments DESC

-- Find avg impressions by brand name
Select brand_name, AVG(impressions) AS AvgImpression
From [SM engagement database]
Group by brand_name
Order by AvgImpression DESC