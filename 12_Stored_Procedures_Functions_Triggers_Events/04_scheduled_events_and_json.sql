/*
===============================================================================
  MODULE 12 - LESSON 04: SCHEDULED EVENTS & MODERN JSON IN MYSQL 8.0
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  1. `CREATE EVENT`: runs SQL automatically on a schedule (every day, week, etc.)!
  2. `JSON` Data Type: store flexible settings/tags inside a column and query
     inside them using `->`, `->>`, and `JSON_TABLE()`!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- PART A: SCHEDULED EVENTS (Built-In Cron Jobs!)
-- Note: Check if MySQL's event scheduler is ON:
--   SHOW VARIABLES LIKE 'event_scheduler';
--   SET GLOBAL event_scheduler = ON;  (requires admin privileges)
-- ----------------------------------------------------------------------------
DROP EVENT IF EXISTS evt_weekly_audit_cleanup;

DELIMITER //

CREATE EVENT evt_weekly_audit_cleanup
ON SCHEDULE EVERY 1 WEEK
STARTS CURRENT_TIMESTAMP + INTERVAL 1 DAY
DO
BEGIN
    -- Example maintenance task: remove audit logs older than 1 year
    DELETE FROM audit_log
    WHERE changed_at < NOW() - INTERVAL 1 YEAR;
END //

DELIMITER ;

SHOW EVENTS FROM school_mastery;

-- Clean up demo event so nothing runs unexpectedly in the background
DROP EVENT IF EXISTS evt_weekly_audit_cleanup;


-- ----------------------------------------------------------------------------
-- PART B: JSON COLUMNS IN MYSQL 8.0+
-- Modern apps often store flexible student preferences (theme, badges, clubs)
-- as JSON! Let's try a quick demo table with JSON extraction operators:
--   - `col->'$.key'`  -> keeps JSON quotes around strings
--   - `col->>'$.key'` -> unquotes text cleanly (most useful!)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS demo_student_profiles;

CREATE TABLE demo_student_profiles (
    student_id INT PRIMARY KEY,
    preferences JSON NOT NULL
);

INSERT INTO demo_student_profiles (student_id, preferences) VALUES
    (1, '{"ui_theme": "dark", "favorite_subject": "SQL", "badges": ["Early Bird", "Honor Roll"]}'),
    (2, '{"ui_theme": "light", "favorite_subject": "Art", "badges": ["Club Leader"]}'),
    (4, '{"ui_theme": "dark", "favorite_subject": "Science", "badges": ["Honor Roll", "Stargazer"]}');

-- Query inside JSON fields just like regular columns!
SELECT
    p.student_id,
    s.first_name,
    p.preferences->>'$.ui_theme'         AS theme,
    p.preferences->>'$.favorite_subject' AS fav_subject,
    JSON_LENGTH(p.preferences, '$.badges') AS total_badges
FROM demo_student_profiles AS p
INNER JOIN students AS s ON p.student_id = s.student_id
WHERE p.preferences->>'$.ui_theme' = 'dark';

DROP TABLE IF EXISTS demo_student_profiles;
