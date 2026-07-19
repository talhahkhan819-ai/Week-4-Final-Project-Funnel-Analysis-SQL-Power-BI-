--Creating a new database for client site analysis
CREATE DATABASE client_site_analysis;

--Drop existing database if it exists
DROP DATABASE IF EXISTS client_site_analysis;

--Creating tables for client site analysis
CREATE TABLE client_site_dataset (
    user_id VARCHAR(20),
    session_id VARCHAR(20),
    event_time TIME,
    event VARCHAR(50),
    device VARCHAR(50),
    region VARCHAR(50),
    channel VARCHAR(50),
    product_category VARCHAR(50),
    revenue DECIMAL(10,2),
    bonus_flag VARCHAR(10)
);

--Importing data into the client_site_dataset table
COPY client_site_dataset
FROM 'D:/Data Analysis/Logic Stack Remote Internship/My Task 4/client_site_dataset.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM client_site_dataset;

--Task 1: Data Exploration
--Total rows in dataset
SELECT COUNT(*) AS total_rows FROM client_site_dataset;

--Total unique users in dataset
SELECT COUNT(DISTINCT user_id) AS unique_users FROM client_site_dataset;

--Total unique sessions in dataset
SELECT COUNT(DISTINCT session_id) AS unique_sessions FROM client_site_dataset;

--Listing all event types
SELECT DISTINCT event FROM client_site_dataset;

--Task 2: Funnel Stage Analysis
--Count total events by type
SELECT event, COUNT(*) AS event_count
FROM client_site_dataset
GROUP BY event;

--Count users per event type
SELECT event, COUNT(DISTINCT user_id) AS unique_users
FROM client_site_dataset
GROUP BY event;

--Find conversion from view → purchase
SELECT
    event,
    COUNT(DISTINCT user_id) AS unique_users
FROM client_site_dataset
WHERE event = 'Purchase'
GROUP BY event;


--Task 3: Revenue Analysis
--Total revenue
SELECT SUM(revenue) AS total_revenue FROM client_site_dataset;

--Revenue by region
SELECT region, SUM(revenue) AS total_revenue
FROM client_site_dataset
GROUP BY region;

--Revenue by channel
SELECT channel, SUM(revenue) AS total_revenue
FROM client_site_dataset
GROUP BY channel;

--Revenue by device
SELECT device, SUM(revenue) AS total_revenue
FROM client_site_dataset
GROUP BY device;

--Task 4: Business Insights Queries
--Top 5 users by revenue
SELECT user_id, SUM(revenue) AS total_revenue
FROM client_site_dataset
GROUP BY user_id
ORDER BY total_revenue DESC
LIMIT 5;

--Best performing channel
SELECT channel, SUM(revenue) AS total_revenue
FROM client_site_dataset
GROUP BY channel
ORDER BY total_revenue DESC
LIMIT 1;

--Highest revenue region
SELECT region, SUM(revenue) AS total_revenue
FROM client_site_dataset
GROUP BY region
ORDER BY total_revenue DESC
LIMIT 1;

--Device with highest conversion rate
SELECT device, COUNT(*) AS total_events, SUM(CASE WHEN event = 'Purchase' THEN 1 ELSE 0 END) AS purchase_events, 
       (SUM(CASE WHEN event = 'Purchase' THEN 1 ELSE 0 END) * 1.0 / COUNT(*)) AS conversion_rate
FROM client_site_dataset
GROUP BY device
ORDER BY conversion_rate DESC
LIMIT 1;

--Task 5: Drop-off Analysis
--Where users drop the most in funnel
WITH funnel_users AS (
    SELECT
        user_id,
        MAX(CASE WHEN LOWER(event) = 'browse' THEN 1 ELSE 0 END) AS browse,
        MAX(CASE WHEN LOWER(event) = 'add to cart' THEN 1 ELSE 0 END) AS add_to_cart,
        MAX(CASE WHEN LOWER(event) = 'checkout' THEN 1 ELSE 0 END) AS checkout,
        MAX(CASE WHEN LOWER(event) = 'purchase' THEN 1 ELSE 0 END) AS purchase
    FROM client_site_dataset
    GROUP BY user_id
)
SELECT
    'Browse -> Add to Cart' AS funnel_stage,
    SUM(browse) AS users_at_previous_stage,
    SUM(add_to_cart) AS users_at_next_stage,
    SUM(browse) - SUM(add_to_cart) AS users_dropped,
    ROUND(100.0 * (SUM(browse) - SUM(add_to_cart)) / NULLIF(SUM(browse), 0), 2) AS drop_off_pct
FROM funnel_users

UNION ALL

SELECT
    'Add to Cart -> Checkout',
    SUM(add_to_cart),
    SUM(checkout),
    SUM(add_to_cart) - SUM(checkout),
    ROUND(100.0 * (SUM(add_to_cart) - SUM(checkout)) / NULLIF(SUM(add_to_cart), 0), 2)
FROM funnel_users

UNION ALL

SELECT
    'Checkout -> Purchase',
    SUM(checkout),
    SUM(purchase),
    SUM(checkout) - SUM(purchase),
    ROUND(100.0 * (SUM(checkout) - SUM(purchase)) / NULLIF(SUM(checkout), 0), 2)
FROM funnel_users
ORDER BY drop_off_pct DESC;


--Event type with lowest conversion
WITH funnel_users AS (
    SELECT
        user_id,
        MAX(CASE WHEN LOWER(event) = 'browse' THEN 1 ELSE 0 END) AS browse,
        MAX(CASE WHEN LOWER(event) = 'add to cart' THEN 1 ELSE 0 END) AS add_to_cart,
        MAX(CASE WHEN LOWER(event) = 'checkout' THEN 1 ELSE 0 END) AS checkout,
        MAX(CASE WHEN LOWER(event) = 'purchase' THEN 1 ELSE 0 END) AS purchase
    FROM client_site_dataset
    GROUP BY user_id
),
stage_conversion AS (
    SELECT
        'Browse -> Add to Cart' AS funnel_stage,
        SUM(browse) AS users_from_previous_stage,
        SUM(add_to_cart) AS users_reaching_next_stage,
        ROUND(100.0 * SUM(add_to_cart) / NULLIF(SUM(browse), 0), 2) AS conversion_rate_pct
    FROM funnel_users

    UNION ALL

    SELECT
        'Add to Cart -> Checkout',
        SUM(add_to_cart),
        SUM(checkout),
        ROUND(100.0 * SUM(checkout) / NULLIF(SUM(add_to_cart), 0), 2)
    FROM funnel_users

    UNION ALL

    SELECT
        'Checkout -> Purchase',
        SUM(checkout),
        SUM(purchase),
        ROUND(100.0 * SUM(purchase) / NULLIF(SUM(checkout), 0), 2)
    FROM funnel_users
)
SELECT *
FROM stage_conversion
ORDER BY conversion_rate_pct ASC
LIMIT 1;


