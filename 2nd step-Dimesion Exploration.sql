-- 2nd step: Dimesion Exploration
-- Exploring all important dimensions to be familiar with the data:
-- Explore all locations the posts come from.
Select distinct location
from [SM engagement database]

-- Explore all platforms the posts are posted from.
Select distinct platform
from [SM engagement database]

-- Explore distinct languages used in the posts.
Select distinct language
from [SM engagement database]

-- Explore distinct topic categories of the posts.
Select distinct topic_category
from [SM engagement database]

-- Explore distinct sentiment labels of the posts.
Select distinct sentiment_label
from [SM engagement database]

-- Explore distinct emotion types of the posts.
Select distinct emotion_type
from [SM engagement database]

-- Explore distinct brand names.
Select distinct brand_name
from [SM engagement database]

-- Explore distinct product names.
Select distinct product_name
from [SM engagement database]

-- Explore distinct campaign names.
Select distinct campaign_name
from [SM engagement database]

-- Explore distinct campaign phases.
Select distinct campaign_phase
from [SM engagement database]