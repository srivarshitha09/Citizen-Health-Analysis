-- ========================================
-- SQL Script: citizen_data_queries.sql
-- Description: SQL queries for Citizen Data Analysis
-- Author: Loka Ananya
-- ========================================

-- 1️⃣ Create table
CREATE TABLE citizen_data (
    Citizen_ID INT PRIMARY KEY,
    Age INT,
    Gender VARCHAR(10),
    Region VARCHAR(20),
    Service_Usage_Frequency INT,
    Last_Visit_Days INT,
    Has_Chronic_Disease VARCHAR(5),
    Satisfaction_Score INT,
    Used_Mobile_App VARCHAR(5),
    Churned VARCHAR(5)
);

-- 2️⃣ Insert sample data (first 10 rows shown, add rest similarly)
INSERT INTO citizen_data VALUES
(1, 45, 'F', 'Urban', 10, 5, 'Yes', 8, 'Yes', 'No'),
(2, 32, 'M', 'Rural', 3, 40, 'No', 4, 'No', 'Yes'),
(3, 61, 'F', 'Urban', 12, 2, 'Yes', 9, 'Yes', 'No'),
(4, 29, 'F', 'Semi-Urban', 2, 50, 'No', 3, 'No', 'Yes'),
(5, 50, 'M', 'Urban', 8, 7, 'Yes', 7, 'Yes', 'No'),
(6, 38, 'F', 'Rural', 4, 25, 'No', 5, 'No', 'Yes'),
(7, 42, 'M', 'Semi-Urban', 6, 10, 'No', 6, 'Yes', 'No'),
(8, 27, 'F', 'Rural', 3, 35, 'No', 4, 'No', 'Yes'),
(9, 56, 'M', 'Urban', 11, 3, 'Yes', 8, 'Yes', 'No'),
(10, 34, 'F', 'Urban', 7, 8, 'No', 7, 'Yes', 'No');
-- Continue inserting remaining rows (11–150)...

-- ========================================
-- 3️⃣ SQL Queries for Analysis
-- ========================================

-- 3.1 Select all data
SELECT * FROM citizen_data;

-- 3.2 Count total citizens
SELECT COUNT(*) AS total_citizens
FROM citizen_data;

-- 3.3 Average age
SELECT AVG(Age) AS average_age
FROM citizen_data;

-- 3.4 Count of citizens by Gender
SELECT Gender, COUNT(*) AS count
FROM citizen_data
GROUP BY Gender;

-- 3.5 Count of citizens by Region
SELECT Region, COUNT(*) AS count
FROM citizen_data
GROUP BY Region;

-- 3.6 Average Satisfaction Score by Gender
SELECT Gender, AVG(Satisfaction_Score) AS avg_satisfaction
FROM citizen_data
GROUP BY Gender;

-- 3.7 Citizens who have chronic disease
SELECT *
FROM citizen_data
WHERE Has_Chronic_Disease = 'Yes';

-- 3.8 Citizens who churned
SELECT *
FROM citizen_data
WHERE Churned = 'Yes';

-- 3.9 Average Service Usage Frequency by Region
SELECT Region, AVG(Service_Usage_Frequency) AS avg_usage
FROM citizen_data
GROUP BY Region;

-- 3.10 Citizens using Mobile App
SELECT *
FROM citizen_data
WHERE Used_Mobile_App = 'Yes';

-- 3.11 Count of churned citizens by Region
SELECT Region, COUNT(*) AS churned_count
FROM citizen_data
WHERE Churned = 'Yes'
GROUP BY Region;

-- 3.12 Maximum and Minimum Satisfaction Score
SELECT MAX(Satisfaction_Score) AS max_score, 
       MIN(Satisfaction_Score) AS min_score
FROM citizen_data;

-- 3.13 Citizens with Age > 50 and Chronic Disease
SELECT *
FROM citizen_data
WHERE Age > 50 AND Has_Chronic_Disease = 'Yes';

-- 3.14 Average Last Visit Days for churned vs non-churned
SELECT Churned, AVG(Last_Visit_Days) AS avg_last_visit
FROM citizen_data
GROUP BY Churned;

-- 3.15 Count of citizens by Age group
SELECT 
    CASE 
        WHEN Age < 30 THEN 'Below 30'
        WHEN Age BETWEEN 30 AND 50 THEN '30-50'
        ELSE 'Above 50'
    END AS age_group,
    COUNT(*) AS count
FROM citizen_data
GROUP BY
    CASE 
        WHEN Age < 30 THEN 'Below 30'
        WHEN Age BETWEEN 30 AND 50 THEN '30-50'
        ELSE 'Above 50'
    END;

-- ========================================
-- End of SQL Script
-- ========================================

