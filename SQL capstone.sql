-- ===== SETUP =====
CREATE TABLE cloud_migration (
    Migration_ID       INTEGER PRIMARY KEY,
    Data_Volume_TB    REAL,
    Migration_Cost_USD REAL,
    Migration_Time_Days REAL,
    Downtime_Hours    REAL,
    Cloud_Provider    TEXT,
    Migration_Type    TEXT,
    Risk_Level        TEXT,
    Success_Status    TEXT
);

PRAGMA table_info(cloud_migration);


-- ===== INSERT CLOUD MIGRATION DATA =====

INSERT INTO cloud_migration VALUES
(1, 10, 5000, 5, 2, 'AWS', 'Lift and Shift', 'Low', 'Successful');
INSERT INTO cloud_migration VALUES
(2, 25, 12000, 10, 4, 'Azure', 'Replatforming', 'Medium', 'Successful');
INSERT INTO cloud_migration VALUES
(3, 50, 22000, 15, 6, 'Google Cloud', 'Refactoring', 'High', 'Successful');
INSERT INTO cloud_migration VALUES
(4, 15, 7500, 7, 3, 'AWS', 'Lift and Shift', 'Low', 'Successful');
INSERT INTO cloud_migration VALUES
(5, 80, 35000, 25, 10, 'Azure', 'Refactoring', 'High', 'Failed');
INSERT INTO cloud_migration VALUES
(6, 30, 15000, 12, 5, 'Google Cloud', 'Replatforming', 'Medium', 'Successful');
INSERT INTO cloud_migration VALUES
(7, 100, 45000, 30, 12, 'AWS', 'Refactoring', 'High', 'Failed');
INSERT INTO cloud_migration VALUES
(8, 20, 9000, 8, 3, 'Azure', 'Lift and Shift', 'Low', 'Successful');
INSERT INTO cloud_migration VALUES
(9, 60, 28000, 20, 8, 'Google Cloud', 'Replatforming', 'Medium', 'Successful');
INSERT INTO cloud_migration VALUES
(10, 40, 18000, 14, 6, 'AWS', 'Replatforming', 'Medium', 'Successful');
INSERT INTO cloud_migration VALUES
(11, 12, 6000, 6, 2, 'Azure', 'Lift and Shift', 'Low', 'Successful');
INSERT INTO cloud_migration VALUES
(12, 90, 40000, 28, 11, 'Google Cloud', 'Refactoring', 'High', 'Failed');
INSERT INTO cloud_migration VALUES
(13, 35, 16000, 11, 4, 'AWS', 'Replatforming', 'Medium', 'Successful');
INSERT INTO cloud_migration VALUES
(14, 70, 32000, 22, 9, 'Azure', 'Refactoring', 'High', 'Successful');
INSERT INTO cloud_migration VALUES
(15, 18, 8500, 7, 3, 'Google Cloud', 'Lift and Shift', 'Low', 'Successful');

SELECT COUNT(*) AS products_loaded FROM cloud_migration;

SELECT * FROM cloud_migration;

SELECT
    Migration_ID,
    Data_Volume_TB,
    Migration_Cost_USD,
    Cloud_Provider
FROM cloud_migration;

-- WHICH CLOUD PROVIDER AND MIGRATION TYPE COMBINATIONS EXIST?

SELECT DISTINCT
    Cloud_Provider,
    Migration_Type
FROM
    cloud_migration;
    
    -- DISPLAY MIGRATION DETAILS WITH CHANGED COLUMN NAMES

SELECT
    Migration_ID AS "MIGRATION ID",
    Data_Volume_TB AS "DATA VOLUME (TB)",
    Migration_Cost_USD AS "MIGRATION COST (USD)"
FROM
    cloud_migration;
    
  -- LIST ALL LIFT AND SHIFT MIGRATIONS

SELECT Migration_ID
FROM cloud_migration
WHERE Migration_Type = 'Lift and Shift';
    
   -- LIST ALL MIGRATIONS THAT ARE NOT LIFT AND SHIFT

SELECT Migration_ID
FROM cloud_migration
WHERE Migration_Type != 'Lift and Shift'; 
    
 -- SHOW MIGRATIONS COSTING 10000 USD OR MORE

SELECT Migration_ID, Migration_Cost_USD
FROM cloud_migration
WHERE Migration_Cost_USD >= 10000;   
    
-- USING AND

SELECT Migration_ID, Cloud_Provider, Data_Volume_TB
FROM cloud_migration
WHERE Cloud_Provider = 'AWS'
AND Data_Volume_TB < 30;

-- USING IN

SELECT Migration_ID, Cloud_Provider, Migration_Cost_USD
FROM cloud_migration
WHERE Cloud_Provider IN ('AWS', 'Azure');

-- USING NOT AND

SELECT *
FROM cloud_migration
WHERE NOT Risk_Level = 'High'
AND Migration_Cost_USD < 20000;

-- USING BETWEEN

SELECT Migration_ID, Migration_Cost_USD
FROM cloud_migration
WHERE Migration_Cost_USD BETWEEN 10000 AND 30000;

-- DISPLAY UNIQUE CLOUD PROVIDERS

SELECT DISTINCT Cloud_Provider
FROM cloud_migration;

-- USING IN

SELECT Migration_ID, Cloud_Provider, Migration_Type
FROM cloud_migration
WHERE Cloud_Provider IN ('AWS', 'Azure', 'Google Cloud');

-- USING NOT IN

SELECT Migration_ID, Cloud_Provider
FROM cloud_migration
WHERE Cloud_Provider NOT IN ('AWS', 'Azure');



