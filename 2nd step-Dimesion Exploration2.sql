-- Explore all brand name and categorise them based on campaign name and platform.
Select distinct platform, campaign_name, brand_name
from [SM engagement database]
order by 1,2,3