/*
===============================================================================
  MODULE 10 - LESSON 03: ALTER TABLE (EVOLVING A TABLE WITHOUT LOSING DATA)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Real apps grow over time! Instead of dropping a table and losing all data,
  use `ALTER TABLE` to:
    - ADD a new column
    - RENAME a column
    - MODIFY a column's data type or size
    - ADD / DROP constraints
    - DROP a column
===============================================================================
*/

USE school_mastery;

-- Start with a small demo table
DROP TABLE IF EXISTS demo_sports_teams;
CREATE TABLE demo_sports_teams (
    team_id   INT AUTO_INCREMENT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL
);

INSERT INTO demo_sports_teams (team_name) VALUES ('Pixel Panthers'), ('Byte Bears');

-- 1. ADD new columns
ALTER TABLE demo_sports_teams
    ADD COLUMN coach_name VARCHAR(80) NULL AFTER team_name,
    ADD COLUMN max_roster INT NOT NULL DEFAULT 20;

-- 2. MODIFY column size (expand team_name from 50 to 100 chars)
ALTER TABLE demo_sports_teams
    MODIFY COLUMN team_name VARCHAR(100) NOT NULL;

-- 3. RENAME a column (MySQL 8.0+ supports clean RENAME COLUMN!)
ALTER TABLE demo_sports_teams
    RENAME COLUMN max_roster TO roster_limit;

-- 4. ADD a CHECK constraint
ALTER TABLE demo_sports_teams
    ADD CONSTRAINT chk_roster_limit CHECK (roster_limit >= 5);

-- Inspect the updated table structure!
DESCRIBE demo_sports_teams;
SELECT * FROM demo_sports_teams;

-- 5. DROP a column
ALTER TABLE demo_sports_teams
    DROP COLUMN coach_name;

DESCRIBE demo_sports_teams;

-- Clean up
DROP TABLE IF EXISTS demo_sports_teams;
