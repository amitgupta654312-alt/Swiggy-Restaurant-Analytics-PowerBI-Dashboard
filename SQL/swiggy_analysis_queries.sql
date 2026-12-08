-- Swiggy Restaurant Analytics Project
CREATE DATABASE IF NOT EXISTS swiggy_analysis;
USE swiggy_analysis;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

CREATE TABLE IF NOT EXISTS swiggy_full (
    `State` VARCHAR(100), `City` VARCHAR(100), `Order Date` VARCHAR(30),
    `Day` VARCHAR(30), `Quarter` VARCHAR(30), `Week` INT,
    `Restaurant Name` VARCHAR(255), `Location` VARCHAR(255),
    `Category` VARCHAR(255), `Dish Name` VARCHAR(255),
    `Food Type` VARCHAR(100), `Price (INR)` DECIMAL(10,2),
    `Rating` DECIMAL(4,2), `Rating Count` INT
);

-- Change this CSV path for your computer. Enable LOCAL INFILE if required.
LOAD DATA LOCAL INFILE 'C:/Users/ASUS/Desktop/Copy of Swiggy Data.csv'
INTO TABLE swiggy_full
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Total records and distinct restaurant names
SELECT COUNT(*) AS total_records FROM swiggy_full;
SELECT COUNT(DISTINCT `Restaurant Name`) AS total_restaurants FROM swiggy_full;

-- Restaurants by state
SELECT `State`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY `State` ORDER BY restaurant_count DESC;

-- Top 10 cities by distinct restaurant names
SELECT `City`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY `City` ORDER BY restaurant_count DESC LIMIT 10;

-- Veg and Non-Veg record counts
SELECT `Food Type`, COUNT(*) AS total_records
FROM swiggy_full GROUP BY `Food Type`;

-- Average food price and rating
SELECT ROUND(AVG(`Price (INR)`), 2) AS average_food_price FROM swiggy_full;
SELECT ROUND(AVG(`Rating`), 2) AS average_rating FROM swiggy_full;

-- Monthly trend (group by year-month, not individual dates)
SELECT DATE_FORMAT(STR_TO_DATE(`Order Date`, '%c/%e/%Y'), '%Y-%m') AS month,
       COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY month ORDER BY month;

-- Daily and weekly trends
SELECT `Day`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY `Day` ORDER BY `Day`;
SELECT `Week`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY `Week` ORDER BY `Week`;

-- Food type analysis
SELECT `Food Type`, COUNT(*) AS total_records,
       ROUND(AVG(`Price (INR)`), 2) AS average_price
FROM swiggy_full GROUP BY `Food Type`;

-- Top 5 states
SELECT `State`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY `State` ORDER BY restaurant_count DESC LIMIT 5;

-- Quarterly performance
SELECT `Quarter`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count,
       ROUND(AVG(`Price (INR)`), 2) AS average_price,
       ROUND(AVG(`Rating`), 2) AS average_rating
FROM swiggy_full GROUP BY `Quarter` ORDER BY `Quarter`;

-- Top 5 cities
SELECT `City`, COUNT(DISTINCT `Restaurant Name`) AS restaurant_count
FROM swiggy_full GROUP BY `City` ORDER BY restaurant_count DESC LIMIT 5;

-- Top 10 restaurants by average rating
SELECT `Restaurant Name`, ROUND(AVG(`Rating`), 2) AS average_rating
FROM swiggy_full GROUP BY `Restaurant Name` ORDER BY average_rating DESC LIMIT 10;

-- Top 10 food categories by record count
SELECT `Category`, COUNT(*) AS total_records
FROM swiggy_full GROUP BY `Category` ORDER BY total_records DESC LIMIT 10;

-- Average price by category
SELECT `Category`, ROUND(AVG(`Price (INR)`), 2) AS average_price
FROM swiggy_full GROUP BY `Category` ORDER BY average_price;

-- Most expensive category by average price
SELECT `Category`, ROUND(AVG(`Price (INR)`), 2) AS average_price
FROM swiggy_full GROUP BY `Category` ORDER BY average_price DESC LIMIT 1;

-- Difference between highest and lowest category average price
SELECT MAX(category_average) - MIN(category_average) AS price_difference
FROM (SELECT `Category`, AVG(`Price (INR)`) AS category_average
      FROM swiggy_full GROUP BY `Category`) AS category_prices;

-- Top 10 most expensive dish rows
SELECT `Dish Name`, `Price (INR)` AS price
FROM swiggy_full ORDER BY `Price (INR)` DESC LIMIT 10;

-- Highest average-rated restaurant
SELECT `Restaurant Name`, ROUND(AVG(`Rating`), 2) AS average_rating
FROM swiggy_full GROUP BY `Restaurant Name` ORDER BY average_rating DESC LIMIT 1;
