-- Campaigns
CREATE TABLE campaigns (
  campaign_id SERIAL PRIMARY KEY,
  campaign_name TEXT,
  start_date DATE,
  end_date DATE,
  budget NUMERIC(10,2)
);

-- Ads
CREATE TABLE ads (
  ad_id SERIAL PRIMARY KEY,
  campaign_id INT REFERENCES campaigns(campaign_id),
  ad_name TEXT,
  ad_type TEXT   -- e.g. image, video
);

-- Impressions (each time ad was shown)
CREATE TABLE ad_impressions (
  impression_id SERIAL PRIMARY KEY,
  ad_id INT REFERENCES ads(ad_id),
  user_id INT,
  device TEXT,
  shown_at TIMESTAMP
);

alter table ad_impressions
add column device_type TEXT;

-- Clicks
CREATE TABLE ad_clicks (
  click_id SERIAL PRIMARY KEY,
  impression_id INT REFERENCES ad_impressions(impression_id),
  clicked_at TIMESTAMP
);

-- Conversions/Purchases
CREATE TABLE conversions (
  conversion_id SERIAL PRIMARY KEY,
  click_id INT REFERENCES ad_clicks(click_id),
  user_id INT,
  revenue NUMERIC(10,2),
  converted_at TIMESTAMP
);

-- Inserting Dataset Values

INSERT INTO campaigns (campaign_name, start_date, end_date, budget) VALUES
('Google Search - Brand',      '2025-01-01', '2025-03-31', 5000.00),
('Facebook Ads - Retargeting', '2025-01-15', '2025-03-15', 4000.00),
('Instagram Stories - Awareness', '2025-02-01', '2025-04-01', 3500.00),
('TikTok Video - UGC',         '2025-01-20', '2025-02-28', 4500.00),
('LinkedIn Sponsored - B2B',   '2025-02-10', '2025-04-15', 6000.00);


-- Campaign 1: Google Search - Brand (campaign_id = 1)
INSERT INTO ads (campaign_id, ad_name, ad_type) VALUES
(1, 'Brand Keyword - Exact Match', 'search'),
(1, 'Brand Keyword - Broad Match', 'search'),
(1, 'Competitor Keyword - Steal Traffic', 'search');

-- Campaign 2: Facebook Ads - Retargeting (campaign_id = 2)
INSERT INTO ads (campaign_id, ad_name, ad_type) VALUES
(2, 'Carousel Retargeting A', 'image'),
(2, 'Carousel Retargeting B', 'image'),
(2, 'Video Retargeting C', 'video');

-- Campaign 3: Instagram Stories - Awareness (campaign_id = 3)
INSERT INTO ads (campaign_id, ad_name, ad_type) VALUES
(3, 'Story Ad - Product Teaser', 'video'),
(3, 'Story Ad - Behind the Scenes', 'video');

-- Campaign 4: TikTok Video - UGC (campaign_id = 4)
INSERT INTO ads (campaign_id, ad_name, ad_type) VALUES
(4, 'UGC Video 1 - Testimonial', 'video'),
(4, 'UGC Video 2 - Challenge', 'video'),
(4, 'Influencer Collab 1', 'video');

-- Campaign 5: LinkedIn Sponsored - B2B (campaign_id = 5)
INSERT INTO ads (campaign_id, ad_name, ad_type) VALUES
(5, 'Whitepaper Promotion', 'image'),
(5, 'Case Study Video', 'video');

-- Optional: create a helper users table (not required, just for clarity)
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    country TEXT
);

INSERT INTO users (user_id, country) VALUES
(10001, 'US'), (10002, 'US'), (10003, 'CA'), (10004, 'UK'), (10005, 'US'),
(10006, 'CA'), (10007, 'US'), (10008, 'IN'), (10009, 'US'), (10010, 'AU'),
(10011, 'UK'), (10012, 'US'), (10013, 'US'), (10014, 'CA'), (10015, 'US'),
(10016, 'IN'), (10017, 'US'), (10018, 'US'), (10019, 'UK'), (10020, 'US'),
(10021, 'US'), (10022, 'CA'), (10023, 'US'), (10024, 'US'), (10025, 'UK'),
(10026, 'US'), (10027, 'US'), (10028, 'CA'), (10029, 'US'), (10030, 'US'),
(10031, 'US'), (10032, 'UK'), (10033, 'US'), (10034, 'CA'), (10035, 'US'),
(10036, 'US'), (10037, 'IN'), (10038, 'US'), (10039, 'US'), (10040, 'US'),
(10041, 'US'), (10042, 'CA'), (10043, 'US'), (10044, 'US'), (10045, 'AU'),
(10046, 'US'), (10047, 'US'), (10048, 'UK'), (10049, 'IN'), (10050, 'US'),
(10051, 'US'), (10052, 'CA'), (10053, 'US'), (10054, 'US'), (10055, 'UK'),
(10056, 'US'), (10057, 'US'), (10058, 'CA'), (10059, 'US'), (10060, 'US'),
(10061, 'US'), (10062, 'UK'), (10063, 'US'), (10064, 'CA'), (10065, 'US'),
(10066, 'US'), (10067, 'IN'), (10068, 'US'), (10069, 'US'), (10070, 'US'),
(10071, 'US'), (10072, 'CA'), (10073, 'US'), (10074, 'US'), (10075, 'AU'),
(10076, 'US'), (10077, 'US'), (10078, 'UK'), (10079, 'IN'), (10080, 'US'),
(10081, 'US'), (10082, 'CA'), (10083, 'US'), (10084, 'US'), (10085, 'UK'),
(10086, 'US'), (10087, 'US'), (10088, 'CA'), (10089, 'US'), (10090, 'US'),
(10091, 'US'), (10092, 'UK'), (10093, 'US'), (10094, 'CA'), (10095, 'US'),
(10096, 'US'), (10097, 'IN'), (10098, 'US'), (10099, 'US'), (10100, 'US');

-- Inserting Ad Impressions Data
INSERT INTO ad_impressions (ad_id, user_id, impression_time, device_type) VALUES
(1, 10001, '2025-01-05 10:23:00', 'Android'),
(1, 10012, '2025-01-05 11:15:42', 'iOS'),
(1, 10027, '2025-01-06 09:54:11', 'Windows'),
(1, 10033, '2025-01-06 12:30:55', 'MacOS'),
(1, 10045, '2025-01-06 13:45:22', 'Safari-Mobile'),
(1, 10018, '2025-01-07 08:15:37', 'ChromeOS'),
(1, 10050, '2025-01-07 09:50:21', 'Linux'),
(1, 10003, '2025-01-07 11:12:10', 'iPadOS'),
(1, 10064, '2025-01-08 15:22:07', 'Android-Tablet'),
(1, 10078, '2025-01-08 17:41:33', 'Android'),
(1, 10007, '2025-01-09 10:05:25', 'iOS'),
(1, 10089, '2025-01-09 11:42:57', 'Android'),
(1, 10021, '2025-01-10 09:17:44', 'Windows'),
(1, 10034, '2025-01-10 14:09:03', 'MacOS'),
(1, 10056, '2025-01-11 16:55:18', 'Safari-Mobile'),
(1, 10072, '2025-01-11 18:12:30', 'iPadOS'),
(1, 10010, '2025-01-12 10:48:29', 'Android'),
(1, 10093, '2025-01-12 13:37:40', 'ChromeOS'),
(1, 10041, '2025-01-13 11:28:14', 'Linux'),
(1, 10059, '2025-01-13 14:05:59', 'Android-Tablet');

INSERT INTO ad_impressions (ad_id, user_id, impression_time, device_type) VALUES
(2, 10002, '2025-02-01 09:05:10', 'Android'),
(2, 10015, '2025-02-01 09:47:22', 'Windows'),
(2, 10028, '2025-02-01 10:15:33', 'MacOS'),
(2, 10039, '2025-02-02 11:22:18', 'iOS'),
(2, 10044, '2025-02-02 12:10:05', 'Linux'),
(2, 10005, '2025-02-02 14:35:52', 'Android'),
(2, 10061, '2025-02-03 09:00:11', 'Safari-Mobile'),
(2, 10019, '2025-02-03 10:45:37', 'Windows'),
(2, 10083, '2025-02-03 11:20:49', 'ChromeOS'),
(2, 10050, '2025-02-04 08:33:21', 'iPadOS'),
(2, 10011, '2025-02-04 09:44:02', 'MacOS'),
(2, 10072, '2025-02-04 10:30:44', 'Android'),
(2, 10036, '2025-02-05 11:05:15', 'Android-Tablet'),
(2, 10064, '2025-02-05 13:25:17', 'Windows'),
(2, 10096, '2025-02-05 15:55:19', 'iOS'),
(2, 10081, '2025-02-06 10:40:12', 'Linux'),
(2, 10055, '2025-02-06 12:18:08', 'Safari-Mobile'),
(2, 10022, '2025-02-06 14:56:44', 'ChromeOS'),
(2, 10047, '2025-02-07 09:10:27', 'MacOS'),
(2, 10030, '2025-02-07 10:05:55', 'Windows');

-- Inserting Ad Clicks Data

INSERT INTO ad_clicks (click_id, impression_id, clicked_at) VALUES
(1,  1,  '2025-01-05 10:25:10'),
(2,  2,  '2025-01-05 10:40:33'),
(3,  4,  '2025-01-05 11:05:20'),
(4,  5,  '2025-01-05 11:50:15'),
(5,  6,  '2025-01-05 13:10:45'),
(6,  8,  '2025-01-06 09:00:30'),
(7,  9,  '2025-01-06 09:35:22'),
(8,  11, '2025-01-07 14:40:55'),
(9,  12, '2025-01-07 15:30:12'),
(10, 13, '2025-01-07 16:05:49'),
(11, 15, '2025-01-08 10:12:34'),
(12, 16, '2025-01-08 11:05:55'),
(13, 18, '2025-01-08 12:34:44'),
(14, 19, '2025-01-08 13:15:15'),
(15, 21, '2025-01-09 08:25:50'),
(16, 22, '2025-01-09 09:40:42'),
(17, 23, '2025-01-09 10:10:10'),
(18, 25, '2025-01-10 14:45:27'),
(19, 26, '2025-01-10 15:20:19'),
(20, 28, '2025-01-10 15:55:00');





-- Basic Metrics like Impressions, Clicks and Conversions 

SELECT
    c.campaign_id,
    c.campaign_name,
    COUNT(DISTINCT i.impression_id) AS impressions,
    COUNT(DISTINCT cl.click_id) AS clicks,
    COUNT(DISTINCT cn.conversion_id) AS conversions
FROM campaigns c
LEFT JOIN ads a ON c.campaign_id = a.campaign_id
LEFT JOIN ad_impressions i ON a.ad_id = i.ad_id
LEFT JOIN ad_clicks cl ON i.impression_id = cl.impression_id
LEFT JOIN conversions cn ON cl.click_id = cn.click_id
GROUP BY c.campaign_id, c.campaign_name;


-- Ad Metrics

SELECT 
    a.ad_id,
    a.ad_name,
    COUNT(DISTINCT i.impression_id) AS impressions,
    COUNT(DISTINCT cl.click_id) AS clicks,
    ROUND(
        COUNT(DISTINCT cl.click_id)::decimal
        / NULLIF(COUNT(DISTINCT i.impression_id), 0) * 100, 2
    ) AS ctr_percent
FROM ads a
LEFT JOIN ad_impressions i ON a.ad_id = i.ad_id
LEFT JOIN ad_clicks cl ON i.impression_id = cl.impression_id
GROUP BY a.ad_id, a.ad_name
ORDER BY ctr_percent DESC;


-- Creating a view for Campaign Performance

CREATE OR REPLACE VIEW campaign_performance_view AS
SELECT 
    c.campaign_id,
    c.campaign_name,
    COUNT(DISTINCT i.impression_id) AS impressions,
    COUNT(DISTINCT cl.click_id) AS clicks,
    ROUND(
        COUNT(DISTINCT cl.click_id)::decimal
        / NULLIF(COUNT(DISTINCT i.impression_id), 0) * 100, 
        2
    ) AS ctr_percent
FROM campaigns c
LEFT JOIN ads a ON c.campaign_id = a.campaign_id
LEFT JOIN ad_impressions i ON a.ad_id = i.ad_id
LEFT JOIN ad_clicks cl ON i.impression_id = cl.impression_id
GROUP BY c.campaign_id, c.campaign_name;



select *
from campaign_performance_view 


