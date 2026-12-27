
-- =====================================================
-- AIRBNB OPEN DATA ANALYSIS
-- SQL BUSINESS ANALYSIS
-- Table: airbnb_listings
-- =====================================================


-- 1. TOTAL NUMBER OF LISTINGS

SELECT
    COUNT(*) AS total_listings
FROM airbnb_listings;


-- 2. TOP 10 NEIGHBOURHOODS BY NUMBER OF LISTINGS

SELECT
    neighbourhood,
    COUNT(*) AS total_listings
FROM airbnb_listings
WHERE neighbourhood IS NOT NULL
GROUP BY neighbourhood
ORDER BY total_listings DESC
LIMIT 10;


-- 3. TOP 10 MOST EXPENSIVE NEIGHBOURHOODS
-- Only neighbourhoods with at least 30 priced listings

SELECT
    neighbourhood,
    COUNT(price) AS listings_with_price,
    ROUND(AVG(price), 2) AS average_price
FROM airbnb_listings
WHERE neighbourhood IS NOT NULL
GROUP BY neighbourhood
HAVING COUNT(price) >= 30
ORDER BY average_price DESC
LIMIT 10;


-- 4. AVERAGE PRICE BY BOROUGH

SELECT
    neighbourhood_group AS borough,
    COUNT(price) AS listings_with_price,
    ROUND(AVG(price), 2) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM airbnb_listings
WHERE price IS NOT NULL
GROUP BY neighbourhood_group
ORDER BY average_price DESC;


-- 5. ROOM TYPE ANALYSIS

SELECT
    room_type,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(AVG(number_of_reviews), 2) AS average_reviews
FROM airbnb_listings
WHERE price IS NOT NULL
GROUP BY room_type
ORDER BY total_listings DESC;


-- 6. TOP 10 HOSTS BY RECORDED LISTING COUNT

SELECT
    host_id,
    host_name,
    calculated_host_listings_count AS listings_count
FROM airbnb_listings
WHERE host_id IS NOT NULL
GROUP BY host_id, host_name, calculated_host_listings_count
ORDER BY listings_count DESC
LIMIT 10;


-- 7. ACTUAL LISTINGS PER HOST

SELECT
    host_id,
    host_name,
    COUNT(*) AS actual_listings
FROM airbnb_listings
WHERE host_id IS NOT NULL
GROUP BY host_id, host_name
ORDER BY actual_listings DESC
LIMIT 10;


-- 8. HOSTS WITH MULTIPLE LISTINGS

SELECT
    host_id,
    host_name,
    COUNT(*) AS actual_listings
FROM airbnb_listings
WHERE host_id IS NOT NULL
GROUP BY host_id, host_name
HAVING COUNT(*) > 1
ORDER BY actual_listings DESC
LIMIT 10;


-- 9. NUMBER OF HOSTS WITH MULTIPLE LISTINGS

SELECT
    COUNT(*) AS hosts_with_multiple_listings
FROM (
    SELECT host_id
    FROM airbnb_listings
    WHERE host_id IS NOT NULL
    GROUP BY host_id
    HAVING COUNT(*) > 1
);


-- 10. REVIEW ANALYSIS BY ROOM TYPE

SELECT
    room_type,
    COUNT(*) AS total_listings,
    ROUND(AVG(number_of_reviews), 2) AS average_reviews,
    ROUND(AVG(review_rate_number), 2) AS average_rating,
    SUM(number_of_reviews) AS total_reviews
FROM airbnb_listings
GROUP BY room_type
ORDER BY average_rating DESC;


-- 11. AVAILABILITY ANALYSIS BY BOROUGH

SELECT
    neighbourhood_group AS borough,
    COUNT(availability_365) AS listings_with_availability,
    ROUND(AVG(availability_365), 2) AS average_availability,
    MIN(availability_365) AS minimum_availability,
    MAX(availability_365) AS maximum_availability
FROM airbnb_listings
WHERE availability_365 IS NOT NULL
GROUP BY neighbourhood_group
ORDER BY average_availability DESC;


-- 12. INSTANT BOOKING ANALYSIS BY ROOM TYPE

SELECT
    room_type,
    instant_bookable,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS average_price
FROM airbnb_listings
WHERE instant_bookable IN ('True', 'False', '1', '0')
GROUP BY room_type, instant_bookable
ORDER BY room_type, instant_bookable;


-- 13. CANCELLATION POLICY ANALYSIS

SELECT
    cancellation_policy,
    COUNT(price) AS listings_with_price,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(AVG(number_of_reviews), 2) AS average_reviews
FROM airbnb_listings
WHERE price IS NOT NULL
GROUP BY cancellation_policy
ORDER BY average_price DESC;


-- 14. FINAL DATABASE VALIDATION

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT host_id) AS unique_hosts,
    COUNT(DISTINCT neighbourhood) AS unique_neighbourhoods,
    COUNT(DISTINCT neighbourhood_group) AS total_boroughs
FROM airbnb_listings;

-- =====================================================
-- END OF AIRBNB SQL ANALYSIS
-- =====================================================
