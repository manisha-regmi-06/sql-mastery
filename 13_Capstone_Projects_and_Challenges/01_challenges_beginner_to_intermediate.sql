/*
===============================================================================
  MODULE 13 - CAPSTONE SET 1: BEGINNER TO INTERMEDIATE CHALLENGES
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  INSTRUCTIONS:
  Read each challenge question, try writing the query yourself first,
  then run the commented solution below it to compare!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- CHALLENGE 1: List all active students in grade_level 8 sorted by GPA (highest first).
--              Show full_name, homeroom, and gpa.
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    homeroom,
    gpa
FROM students
WHERE grade_level = 8
  AND is_active = TRUE
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 2: Find all students who do NOT have a school email yet.
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    first_name,
    last_name,
    grade_level
FROM students
WHERE email IS NULL;


-- ----------------------------------------------------------------------------
-- CHALLENGE 3: List all vegetarian canteen items priced at $3.00 or less,
--              showing price with a 10% student club discount.
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    category,
    price                    AS regular_price,
    ROUND(price * 0.90, 2)   AS discounted_price
FROM canteen_menu
WHERE is_vegetarian = TRUE
  AND price <= 3.00
ORDER BY discounted_price ASC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 4: Find the total number of students and average GPA per grade_level
--              (active students only). Exclude grades with fewer than 2 students.
-- ----------------------------------------------------------------------------
SELECT
    grade_level,
    COUNT(*)           AS student_count,
    ROUND(AVG(gpa), 2) AS avg_gpa
FROM students
WHERE is_active = TRUE
GROUP BY grade_level
HAVING COUNT(*) >= 2
ORDER BY grade_level;


-- ----------------------------------------------------------------------------
-- CHALLENGE 5: Library Detective — List all unreturned books (`return_date IS NULL`)
--              with the book title, student's full name, and due_date.
-- ----------------------------------------------------------------------------
SELECT
    lb.title                               AS book_title,
    CONCAT(s.first_name, ' ', s.last_name) AS borrower_name,
    bl.borrow_date,
    bl.due_date
FROM book_loans AS bl
INNER JOIN library_books AS lb ON bl.book_id    = lb.book_id
INNER JOIN students      AS s  ON bl.student_id = s.student_id
WHERE bl.return_date IS NULL
ORDER BY bl.due_date ASC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 6: Find active students who are NOT enrolled in ANY course yet!
--              (Hint: LEFT JOIN + IS NULL!)
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.grade_level
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL
  AND s.is_active = TRUE;


-- ----------------------------------------------------------------------------
-- CHALLENGE 7: Show the top 3 best-selling canteen menu items by total revenue.
-- ----------------------------------------------------------------------------
SELECT
    cm.item_name,
    SUM(co.quantity)     AS total_units_sold,
    SUM(co.total_amount) AS total_revenue
FROM canteen_orders AS co
INNER JOIN canteen_menu AS cm
    ON co.item_id = cm.item_id
GROUP BY cm.item_id, cm.item_name
ORDER BY total_revenue DESC
LIMIT 3;


-- ----------------------------------------------------------------------------
-- CHALLENGE 8: List every club, its meeting day, and a comma-separated list of
--              its members' full names (alphabetical).
-- ----------------------------------------------------------------------------
SELECT
    sc.club_name,
    sc.meeting_day,
    COUNT(cm.student_id) AS member_count,
    GROUP_CONCAT(
        CONCAT(s.first_name, ' ', s.last_name)
        ORDER BY s.first_name ASC
        SEPARATOR ', '
    ) AS members_list
FROM school_clubs AS sc
LEFT JOIN club_members AS cm ON sc.club_id    = cm.club_id
LEFT JOIN students     AS s  ON cm.student_id = s.student_id
GROUP BY sc.club_id, sc.club_name, sc.meeting_day
ORDER BY member_count DESC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 9: Classify every teacher by years of service (from hire_date to today):
--              >= 8 years -> 'Veteran', >= 4 years -> 'Experienced', else 'Newer'
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(first_name, ' ', last_name) AS teacher_name,
    department,
    hire_date,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_at_school,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) >= 8 THEN 'Veteran'
        WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) >= 4 THEN 'Experienced'
        ELSE 'Newer'
    END AS experience_tier
FROM teachers
ORDER BY hire_date ASC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 10: Find students who joined MORE THAN ONE school club!
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(cm.club_id)                      AS clubs_joined
FROM students AS s
INNER JOIN club_members AS cm
    ON s.student_id = cm.student_id
GROUP BY s.student_id, student_name
HAVING COUNT(cm.club_id) > 1
ORDER BY clubs_joined DESC;
