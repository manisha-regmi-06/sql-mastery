/*
===============================================================================
  MODULE 06 - LESSON 01: INNER JOIN (MATCHING ROWS ACROSS TABLES)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Connect tables using matching IDs (`ON table1.id = table2.id`).
  Use short table aliases (`s` for students, `c` for courses) so queries stay
  clean and readable!
  Note: Writing `JOIN` by itself in MySQL means `INNER JOIN`.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Joining 2 Tables (Courses + Teachers)
-- Notice Course 8 ('3D Animation Workshop') has teacher_id = NULL, so INNER JOIN
-- leaves it out because it has no matching teacher!
-- ----------------------------------------------------------------------------
SELECT
    c.course_code,
    c.course_name,
    c.room_number,
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    t.department
FROM courses AS c
INNER JOIN teachers AS t
    ON c.teacher_id = t.teacher_id
ORDER BY c.course_code;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Joining 3 Tables (Students -> Enrollments -> Courses)
-- Let's build a real Report Card for 'Spring 2026'!
-- Notice: Both `students` and `courses` don't connect directly—they connect
-- through the `enrollments` bridge table!
-- ----------------------------------------------------------------------------
SELECT
    s.homeroom,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.course_name,
    e.semester,
    e.score
FROM enrollments AS e
INNER JOIN students AS s
    ON e.student_id = s.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id
WHERE e.semester = 'Spring 2026'
ORDER BY s.homeroom, s.last_name, c.course_code;

/*
  LINE-BY-LINE EXPLANATION (3-Table INNER JOIN):
  - `FROM enrollments AS e`      : Starts at the bridge table connecting students and courses.
  - `INNER JOIN students AS s`   : Looks up each student's name and homeroom via `student_id`.
  - `INNER JOIN courses AS c`    : Looks up each course's code and title via `course_id`.
  - `WHERE e.semester = ...`     : Keeps only Spring 2026 enrollment rows.
  - `ORDER BY ...`               : Sorts neatly by homeroom, student last name, then course.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Joining 4 Tables + Aggregation!
-- Show each club, its teacher advisor, and how many students joined!
-- ----------------------------------------------------------------------------
SELECT
    sc.club_name,
    sc.meeting_day,
    CONCAT(t.first_name, ' ', t.last_name) AS advisor_name,
    COUNT(cm.student_id)                   AS member_count
FROM school_clubs AS sc
INNER JOIN teachers AS t
    ON sc.advisor_id = t.teacher_id
INNER JOIN club_members AS cm
    ON sc.club_id = cm.club_id
GROUP BY
    sc.club_id,
    sc.club_name,
    sc.meeting_day,
    advisor_name
ORDER BY member_count DESC;
