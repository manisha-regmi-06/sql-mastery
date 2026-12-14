/*
===============================================================================
  MODULE 10 - LESSON 04: DATABASE NORMALIZATION (1NF -> 2NF -> 3NF)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  WHY NORMALIZE?
  Imagine tracking everything in ONE flat, unnormalized spreadsheet:
    (student_id, student_name, homeroom, clubs_list, advisor_name, advisor_email)
    1 | Aarav | 8A | "Coding, Chess" | "Ms. Vance, Mr. Chen" | ...

  WHY IS THIS BAD?
    1. Searching "who is in Chess?" is painful when clubs are jammed in one cell!
    2. If Ms. Vance changes her email, you have to update 20 rows (and might miss 1!).
    3. You can't add a new club unless a student joins it first!

  NORMALIZATION FIXES THIS IN 3 CLEAN STEPS:
    - 1NF (First Normal Form)  : One value per cell (no comma-lists!), plus a Primary Key.
    - 2NF (Second Normal Form) : No partial dependencies (every column depends on the
                                 WHOLE Primary Key, not just half of a composite key!).
    - 3NF (Third Normal Form)  : No transitive dependencies (non-key columns shouldn't
                                 depend on OTHER non-key columns—move advisor_email
                                 into `teachers`, not `club_members`!).
===============================================================================
*/

USE school_mastery;

-- Look how `school_mastery` ALREADY models clean 3NF!
-- Let's prove it by joining our 3 normalized tables (`students`, `club_members`,
-- `school_clubs`, `teachers`) to produce that exact report cleanly with ZERO
-- duplicated advisor emails or comma-jammed storage!
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.homeroom,
    sc.club_name,
    cm.role,
    CONCAT(t.first_name, ' ', t.last_name) AS advisor_name,
    t.email                                AS advisor_email
FROM club_members AS cm
INNER JOIN students     AS s  ON cm.student_id = s.student_id
INNER JOIN school_clubs AS sc ON cm.club_id    = sc.club_id
LEFT  JOIN teachers     AS t  ON sc.advisor_id = t.teacher_id
ORDER BY s.student_id, sc.club_name;
