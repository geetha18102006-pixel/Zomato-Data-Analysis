-- ==========================================
-- ZOMATO RESTAURANT DATA ANALYSIS PROJECT
-- ==========================================

USE zomato_db;
-- ==========================================
-- SECTION 1 : DATA EXPLORATION
-- ==========================================

-- Business Question 1
-- Find the total number of restaurants in the dataset.

SELECT COUNT(*) AS total_restaurants
FROM zomato;
-- Business Question 2
-- Find the total number of unique restaurant types.

SELECT COUNT(DISTINCT `listed_in(type)`) AS total_restaurant_types
FROM zomato;
-- Business Question 3
-- Display all unique restaurant types.

SELECT DISTINCT `listed_in(type)` AS restaurant_type
FROM zomato;
-- Business Question 4
-- Find the total number of restaurants that allow online ordering.

SELECT COUNT(*) AS online_order_restaurants
FROM zomato
WHERE online_order = 'Yes';
-- Business Question 5
-- Find the total number of restaurants that allow table booking.

SELECT COUNT(*) AS table_booking_restaurants
FROM zomato
WHERE book_table = 'Yes';
-- Business Question 6
-- Find the highest, lowest and average votes.

SELECT
    MAX(votes) AS highest_votes,
    MIN(votes) AS lowest_votes,
    AVG(votes) AS average_votes
FROM zomato;
-- Business Question 7
-- Find the total votes.

SELECT
    SUM(votes) AS total_votes
FROM zomato;
-- Business Question 8
-- Display the top 10 restaurants based on votes.

SELECT
    name,
    votes
FROM zomato
ORDER BY votes DESC
LIMIT 10;
-- Business Question 9
-- Display the top 10 highest-rated restaurants.

SELECT
    name,
    rate
FROM zomato
ORDER BY rate DESC
LIMIT 10;
-- Business Question 10
-- Count restaurants in each restaurant type.

SELECT
    `listed_in(type)` AS restaurant_type,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY `listed_in(type)`
ORDER BY total_restaurants DESC;
-- Business Question 11
-- Display restaurants with more than 500 votes.

SELECT
    name,
    votes,
    rate
FROM zomato
WHERE votes > 500
ORDER BY votes DESC;
-- Business Question 12
-- Display restaurants with ratings greater than 4.5.

SELECT
    name,
    rate
FROM zomato
WHERE rate > 4.5
ORDER BY rate DESC;
-- Business Question 13
-- Restaurants with online ordering and more than 200 votes.

SELECT
    name,
    votes,
    rate
FROM zomato
WHERE online_order = 'Yes'
  AND votes > 200
ORDER BY votes DESC;
-- Business Question 14
-- Restaurants with table booking and rating above 4.0.

SELECT
    name,
    rate
FROM zomato
WHERE book_table = 'Yes'
  AND rate > 4.0
ORDER BY rate DESC;
-- Business Question 15
-- Restaurants with votes between 100 and 500.

SELECT
    name,
    votes
FROM zomato
WHERE votes BETWEEN 100 AND 500
ORDER BY votes DESC;
-- Business Question 16
-- Find restaurants where online ordering is not available.

SELECT
    name,
    online_order
FROM zomato
WHERE online_order = 'No';
-- Business Question 17
-- Find restaurants where table booking is not available.

SELECT
    name,
    book_table
FROM zomato
WHERE book_table = 'No';
-- Business Question 18
-- Find restaurants whose names start with 'A'.

SELECT
    name
FROM zomato
WHERE name LIKE 'A%';
-- Business Question 19
-- Find restaurants containing 'Cafe' in their names.

SELECT
    name
FROM zomato
WHERE name LIKE '%Cafe%';
-- Business Question 20
-- Display restaurants that are either Dining or Cafes.

SELECT
    name,
    `listed_in(type)` AS restaurant_type
FROM zomato
WHERE `listed_in(type)` IN ('Dining', 'Cafes');
-- Business Question 21
-- Find the average votes for each restaurant type.

SELECT
    `listed_in(type)` AS restaurant_type,
    AVG(votes) AS average_votes
FROM zomato
GROUP BY `listed_in(type)`
ORDER BY average_votes DESC;
-- Business Question 22
-- Find the highest votes in each restaurant type.

SELECT
    `listed_in(type)` AS restaurant_type,
    MAX(votes) AS highest_votes
FROM zomato
GROUP BY `listed_in(type)`
ORDER BY highest_votes DESC;
-- Business Question 23
-- Find the total votes for each restaurant type.

SELECT
    `listed_in(type)` AS restaurant_type,
    SUM(votes) AS total_votes
FROM zomato
GROUP BY `listed_in(type)`
ORDER BY total_votes DESC;
-- Business Question 24
-- Display restaurant types with more than 20 restaurants.

SELECT
    `listed_in(type)` AS restaurant_type,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY `listed_in(type)`
HAVING COUNT(*) > 20
ORDER BY total_restaurants DESC;
-- Business Question 25
-- Count restaurants based on online ordering.

SELECT
    online_order,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY online_order;
-- Business Question 26
-- Find the restaurant with the highest votes.

SELECT
    name,
    votes
FROM zomato
WHERE votes = (
    SELECT MAX(votes)
    FROM zomato
);
-- Business Question 27
-- Restaurants with above-average votes.

SELECT
    name,
    votes
FROM zomato
WHERE votes > (
    SELECT AVG(votes)
    FROM zomato
)
ORDER BY votes DESC;
-- Business Question 28
-- Create a view for online order restaurants.
DROP VIEW IF EXISTS online_order_restaurants;

CREATE VIEW online_order_restaurants AS
SELECT
    name,
    rate,
    votes
FROM zomato
WHERE online_order = 'Yes';
SELECT * FROM online_order_restaurants;
-- Business Question 29
-- Display the online order view.

SELECT *
FROM online_order_restaurants;
-- Business Question 30
-- Create a view for popular restaurants.

CREATE VIEW popular_restaurants AS
SELECT
    name,
    votes,
    rate
FROM zomato
WHERE votes > 500;
-- Business Question 31
-- Classify restaurants based on customer engagement.

SELECT
    name,
    votes,
    CASE
        WHEN votes >= 1000 THEN 'Highly Popular'
        WHEN votes >= 500 THEN 'Popular'
        WHEN votes >= 100 THEN 'Average'
        ELSE 'Low Popularity'
    END AS popularity
FROM zomato
ORDER BY votes DESC;
-- Business Question 32
-- Show online ordering status.

SELECT
    name,
    CASE
        WHEN online_order = 'Yes' THEN 'Online Available'
        ELSE 'Offline Only'
    END AS order_status
FROM zomato;
-- Business Question 33
-- Show booking status.

SELECT
    name,
    CASE
        WHEN book_table = 'Yes' THEN 'Table Booking Available'
        ELSE 'No Table Booking'
    END AS booking_status
FROM zomato;
-- Business Question 34
-- Count restaurants by online ordering status.

SELECT
    online_order,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY online_order;
-- Business Question 35
-- Count restaurants by table booking status.

SELECT
    book_table,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY book_table;
-- Business Question 36
-- Find the average rating for each restaurant type.

SELECT
    `listed_in(type)` AS restaurant_type,
    AVG(rate) AS average_rating
FROM zomato
GROUP BY `listed_in(type)`
ORDER BY average_rating DESC;
-- Business Question 37
-- Find the highest rating in each restaurant type.

SELECT
    `listed_in(type)` AS restaurant_type,
    MAX(rate) AS highest_rating
FROM zomato
GROUP BY `listed_in(type)`
ORDER BY highest_rating DESC;
-- Business Question 38
-- Count restaurants by type and online order status.

SELECT
    `listed_in(type)` AS restaurant_type,
    online_order,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY `listed_in(type)`, online_order
ORDER BY restaurant_type;
-- Business Question 39
-- Top 5 online-order restaurants by votes.

SELECT
    name,
    votes,
    rate
FROM zomato
WHERE online_order = 'Yes'
ORDER BY votes DESC
LIMIT 5;
-- Business Question 40
-- Number of restaurants based on online ordering.

SELECT
    online_order,
    COUNT(*) AS total_restaurants
FROM zomato
GROUP BY online_order
ORDER BY total_restaurants DESC;
-- ==========================================
-- SECTION 7 : DATA CLEANING
-- ==========================================

-- Business Question 41
-- Check for NULL values in important columns.

SELECT
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS null_name,
    SUM(CASE WHEN rate IS NULL THEN 1 ELSE 0 END) AS null_rate,
    SUM(CASE WHEN votes IS NULL THEN 1 ELSE 0 END) AS null_votes,
    SUM(CASE WHEN online_order IS NULL THEN 1 ELSE 0 END) AS null_online_order,
    SUM(CASE WHEN book_table IS NULL THEN 1 ELSE 0 END) AS null_book_table
FROM zomato;
-- Business Question 42
-- Check for duplicate records.

SELECT
    name,
    rate,
    votes,
    online_order,
    book_table,
    COUNT(*) AS duplicate_count
FROM zomato
GROUP BY
    name,
    rate,
    votes,
    online_order,
    book_table
HAVING COUNT(*) > 1;
-- Business Question 43
-- View all records for duplicate restaurant names.

SELECT *
FROM zomato
WHERE name IN ('San Churro Cafe', 'Onesta', 'CAFE NOVA')
ORDER BY name;
-- Business Question 44
-- Check unique values in Online Order and Table Booking.

SELECT DISTINCT online_order
FROM zomato;

SELECT DISTINCT book_table
FROM zomato;