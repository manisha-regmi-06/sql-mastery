/*
===============================================================================
  MODULE 10 - LESSON 01: MYSQL DATA TYPES & CREATE TABLE
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Pick the right "container shape" for every column!
  Picking good data types saves disk space and prevents bugs:
    - Whole numbers    : TINYINT, SMALLINT, INT, BIGINT
    - Exact money/GPA  : DECIMAL(p, s)  (NEVER use FLOAT/DOUBLE for money!)
    - Text             : CHAR(n) (fixed length), VARCHAR(n) (variable), TEXT
    - Dates & Times    : DATE, TIME, DATETIME, TIMESTAMP, YEAR
    - Choices          : ENUM('A','B','C')
    - True/False       : BOOLEAN (stored as TINYINT(1) in MySQL)
===============================================================================
*/

USE school_mastery;

-- Let's design a brand-new `school_lockers` table as a clean demo!
DROP TABLE IF EXISTS demo_school_lockers;

CREATE TABLE demo_school_lockers (
    locker_id     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, -- Positive numbers only!
    locker_code   CHAR(6) NOT NULL UNIQUE,                 -- Always 6 chars like 'L-204A' -> CHAR(6) is great!
    floor_number  TINYINT NOT NULL,                        -- Small integer (-128 to 127)
    hallway_wing  ENUM('North', 'South', 'East', 'West') NOT NULL, -- Only these 4 words allowed!
    rental_fee    DECIMAL(5, 2) NOT NULL DEFAULT 15.00,    -- Exact dollars & cents (up to 999.99)
    has_combo_lock BOOLEAN NOT NULL DEFAULT TRUE,
    assigned_date DATE NULL,
    notes         VARCHAR(200) NULL                        -- Variable length up to 200 chars
);

/*
  LINE-BY-LINE EXPLANATION (Data Types & Table Definition):
  - `INT UNSIGNED`: Disallows negative integers and doubles the positive ID capacity.
  - `CHAR(6)`     : Fixed 6-character string—ideal when codes always have identical length.
  - `ENUM(...)`   : Restricts values to one of the 4 listed wing names (rejects typos).
  - `DECIMAL(5,2)`: Exact 5 total digits with 2 decimal places (max `999.99`)—use DECIMAL
                    instead of FLOAT/DOUBLE for money so rounding errors never occur.
*/

-- Insert a couple of sample lockers to test our data types!
INSERT INTO demo_school_lockers (locker_code, floor_number, hallway_wing, rental_fee, assigned_date, notes)
VALUES
    ('L-101A', 1, 'North', 15.00, '2025-08-25', 'Near science lab'),
    ('L-204B', 2, 'East',  15.00, NULL,         'Spare locker');

SELECT * FROM demo_school_lockers;

-- Clean up demo table
DROP TABLE IF EXISTS demo_school_lockers;
