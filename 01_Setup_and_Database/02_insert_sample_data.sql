/*
===============================================================================
  MODULE 01 - FILE 02: INSERT SAMPLE DATA (SEED DATA)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  OVERVIEW:
  Populates all tables in `school_mastery` with a balanced sample dataset
  covering faculty, students, courses, multi-semester enrollments, clubs,
  library loans, and canteen orders.
  Run this entire script right after 01_create_database_and_tables.sql.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- 1. INSERT TEACHERS
-- Notice we insert senior teachers (mentor_id = NULL) before newer teachers
-- who reference them as mentors, so the Foreign Key stays happy!
-- ----------------------------------------------------------------------------
INSERT INTO teachers (teacher_id, first_name, last_name, email, department, hire_date, salary, mentor_id) VALUES
    (1, 'Eleanor', 'Vance',     'evance@pixelhigh.edu',     'Computer Science', '2015-08-15', 74000.00, NULL),
    (2, 'Marcus',  'Chen',      'mchen@pixelhigh.edu',      'Mathematics',      '2017-01-10', 69500.00, NULL),
    (3, 'Priya',   'Sharma',    'psharma@pixelhigh.edu',    'Science',          '2018-09-01', 67000.00, 1),
    (4, 'David',   'Okafor',    'dokafor@pixelhigh.edu',    'English',          '2019-08-20', 63000.00, 2),
    (5, 'Sofia',   'Martinez',  'smartinez@pixelhigh.edu',  'Arts',             '2021-08-18', 58500.00, 4),
    (6, 'Liam',    'Gallagher', 'lgallagher@pixelhigh.edu', 'Computer Science', '2023-08-14', 56000.00, 3),
    (7, 'Hannah',  'Kim',       'hkim@pixelhigh.edu',       'History',          '2022-01-12', 60000.00, 2);

-- ----------------------------------------------------------------------------
-- 2. INSERT STUDENTS
-- Includes varied grade levels (6-9), intentional NULL nicknames and emails
-- for NULL-handling exercises, tied GPAs (for RANK vs DENSE_RANK), and one
-- inactive student.
-- ----------------------------------------------------------------------------
INSERT INTO students (student_id, first_name, last_name, nickname, email, grade_level, homeroom, date_of_birth, gpa, canteen_balance, enrolled_year, is_active) VALUES
    (1,  'Aarav',   'Patel',      'Ace',       'aarav.patel@student.pixelhigh.edu',   8, '8A', '2012-03-14', 3.92, 34.50, 2024, TRUE),
    (2,  'Maya',    'Lin',        'Sparky',    'maya.lin@student.pixelhigh.edu',      8, '8A', '2012-07-22', 3.92, 25.00, 2024, TRUE),
    (3,  'Noah',    'Williams',   NULL,        'noah.w@student.pixelhigh.edu',        8, '8A', '2012-11-05', 3.45, 12.75, 2024, TRUE),
    (4,  'Zoe',     'Hernandez',  'Zee',       'zoe.h@student.pixelhigh.edu',         8, '8B', '2012-01-30', 3.78, 40.00, 2024, TRUE),
    (5,  'Ethan',   'Brooks',     'Byte',      'ethan.brooks@student.pixelhigh.edu',  8, '8B', '2012-05-19', 2.95,  8.50, 2024, TRUE),
    (6,  'Chloe',   'Tanaka',     NULL,        'chloe.t@student.pixelhigh.edu',       8, '8B', '2012-09-12', 3.60, 19.25, 2024, TRUE),
    (7,  'Lucas',   'Silva',      'Luke',      'lucas.silva@student.pixelhigh.edu',   8, '8C', '2012-04-08', 3.15, 15.00, 2024, TRUE),
    (8,  'Amara',   'Nwosu',      'Amy',       'amara.n@student.pixelhigh.edu',       8, '8C', '2012-08-27', 3.85, 28.00, 2024, TRUE),
    (9,  'Oliver',  'Grant',      'Ollie',     NULL,                                  8, '8C', '2012-12-03', 2.75,  5.00, 2024, TRUE),
    (10, 'Sofia',   'Alvarez',    'Sofi',      'sofia.a@student.pixelhigh.edu',       7, '7A', '2013-02-17', 3.70, 22.50, 2025, TRUE),
    (11, 'Leo',     'Kowalski',   NULL,        'leo.k@student.pixelhigh.edu',         7, '7A', '2013-06-25', 3.30, 18.00, 2025, TRUE),
    (12, 'Isabella','Rossi',      'Bella',     'bella.r@student.pixelhigh.edu',       9, '9A', '2011-10-11', 3.95, 50.00, 2023, TRUE),
    (13, 'Mason',   'Reed',       'Mase',      'mason.r@student.pixelhigh.edu',       9, '9A', '2011-04-29', 3.10, 14.00, 2023, TRUE),
    (14, 'Nadia',   'Hassan',     NULL,        'nadia.h@student.pixelhigh.edu',       8, '8A', '2012-06-09', 3.65, 31.00, 2024, TRUE),
    (15, 'Tyler',   'Nguyen',     'Ty',        NULL,                                  6, '6A', '2014-01-15', NULL, 20.00, 2026, TRUE),  -- New transfer student (no GPA/email yet!)
    (16, 'Emma',    'Stonebridge','Em',        'emma.s@student.pixelhigh.edu',        8, '8B', '2012-03-28', 3.40,  0.00, 2024, FALSE); -- Transferred out (inactive)

-- ----------------------------------------------------------------------------
-- 3. INSERT COURSES
-- Note: Teacher 7 (Hannah Kim) is not assigned a course yet, and Course 8
-- ('ART-802') currently has teacher_id = NULL—perfect for JOIN lessons!
-- ----------------------------------------------------------------------------
INSERT INTO courses (course_id, course_code, course_name, department, teacher_id, room_number, credits, max_capacity) VALUES
    (1, 'CS-801',   'Intro to Databases & SQL',   'Computer Science', 1,    'Lab 204', 1.5, 25),
    (2, 'CS-802',   'Python Game Programming',    'Computer Science', 6,    'Lab 205', 1.5, 24),
    (3, 'MATH-801', 'Algebra I Honors',           'Mathematics',      2,    'Room 101', 1.0, 28),
    (4, 'SCI-801',  'Earth & Space Science',      'Science',          3,    'Lab 302', 1.0, 26),
    (5, 'ENG-801',  'Creative Writing & Lit',     'English',          4,    'Room 110', 1.0, 28),
    (6, 'ART-801',  'Digital Illustration',       'Arts',             5,    'Studio 1', 0.5, 20),
    (7, 'MATH-701', 'Pre-Algebra Foundations',    'Mathematics',      2,    'Room 102', 1.0, 25),
    (8, 'ART-802',  '3D Animation Workshop',      'Arts',             NULL, 'Studio 2', 0.5, 18); -- No teacher assigned yet!

-- ----------------------------------------------------------------------------
-- 4. INSERT ENROLLMENTS
-- Includes 'Fall 2025' and 'Spring 2026' so students can track improvement!
-- Note: Student 15 (Tyler) and Course 8 (3D Animation) have 0 enrollments.
-- ----------------------------------------------------------------------------
INSERT INTO enrollments (student_id, course_id, semester, score, enrolled_date) VALUES
    -- Fall 2025
    (1,  1, 'Fall 2025',   94.50, '2025-08-25'),
    (1,  3, 'Fall 2025',   91.00, '2025-08-25'),
    (1,  4, 'Fall 2025',   88.50, '2025-08-25'),
    (2,  1, 'Fall 2025',   96.00, '2025-08-25'),
    (2,  3, 'Fall 2025',   89.00, '2025-08-25'),
    (2,  6, 'Fall 2025',   95.00, '2025-08-26'),
    (3,  1, 'Fall 2025',   82.00, '2025-08-25'),
    (3,  5, 'Fall 2025',   85.50, '2025-08-25'),
    (4,  1, 'Fall 2025',   90.00, '2025-08-25'),
    (4,  4, 'Fall 2025',   92.50, '2025-08-25'),
    (5,  1, 'Fall 2025',   71.50, '2025-08-26'),
    (5,  3, 'Fall 2025',   68.00, '2025-08-26'),
    (6,  3, 'Fall 2025',   87.00, '2025-08-25'),
    (6,  5, 'Fall 2025',   91.00, '2025-08-25'),
    (7,  2, 'Fall 2025',   79.00, '2025-08-26'),
    (7,  4, 'Fall 2025',   76.50, '2025-08-26'),
    (8,  1, 'Fall 2025',   93.00, '2025-08-25'),
    (8,  3, 'Fall 2025',   90.50, '2025-08-25'),
    (9,  2, 'Fall 2025',   64.00, '2025-08-27'),
    (10, 7, 'Fall 2025',   88.00, '2025-08-25'),
    (11, 7, 'Fall 2025',   81.50, '2025-08-25'),
    (12, 1, 'Fall 2025',   97.50, '2025-08-25'),
    (13, 2, 'Fall 2025',   75.00, '2025-08-26'),
    (14, 1, 'Fall 2025',   89.00, '2025-08-25'),

    -- Spring 2026 (great for comparing semester-over-semester scores!)
    (1,  1, 'Spring 2026', 98.00, '2026-01-12'),
    (1,  2, 'Spring 2026', 95.00, '2026-01-12'),
    (2,  1, 'Spring 2026', 97.00, '2026-01-12'),
    (2,  2, 'Spring 2026', 93.50, '2026-01-12'),
    (3,  1, 'Spring 2026', 86.00, '2026-01-12'),
    (4,  1, 'Spring 2026', 94.00, '2026-01-12'),
    (4,  6, 'Spring 2026', 91.00, '2026-01-13'),
    (5,  1, 'Spring 2026', 78.00, '2026-01-12'),
    (5,  3, 'Spring 2026', 74.50, '2026-01-12'),
    (6,  1, 'Spring 2026', 88.50, '2026-01-12'),
    (7,  2, 'Spring 2026', 83.00, '2026-01-13'),
    (8,  1, 'Spring 2026', 96.50, '2026-01-12'),
    (8,  4, 'Spring 2026', NULL,  '2026-01-14'), -- Score not entered yet (NULL!)
    (9,  2, 'Spring 2026', 70.00, '2026-01-13'),
    (14, 1, 'Spring 2026', 92.00, '2026-01-12'),
    (14, 5, 'Spring 2026', NULL,  '2026-01-14'); -- Score not entered yet (NULL!)

-- ----------------------------------------------------------------------------
-- 5. INSERT SCHOOL CLUBS & MEMBERS
-- ----------------------------------------------------------------------------
INSERT INTO school_clubs (club_id, club_name, category, advisor_id, meeting_day) VALUES
    (1, 'Coding & Robotics Club', 'STEM',     1, 'Tuesday'),
    (2, 'Chess Strategists',      'Academic', 2, 'Wednesday'),
    (3, 'Digital Art Guild',      'Arts',     5, 'Thursday'),
    (4, 'Astronomy Watchers',     'STEM',     3, 'Friday'),
    (5, 'Debate Society',         'Academic', 4, 'Monday');

INSERT INTO club_members (student_id, club_id, role, joined_date) VALUES
    (1,  1, 'President',      '2024-09-10'),
    (1,  2, 'Member',         '2024-09-12'),
    (2,  1, 'Vice President', '2024-09-10'),
    (2,  3, 'President',      '2024-09-15'),
    (3,  2, 'Treasurer',      '2024-09-12'),
    (4,  3, 'Member',         '2024-09-15'),
    (4,  4, 'President',      '2024-09-20'),
    (5,  1, 'Member',         '2025-01-20'),
    (6,  5, 'President',      '2024-09-11'),
    (7,  1, 'Member',         '2025-02-01'),
    (8,  1, 'Treasurer',      '2024-09-10'),
    (8,  4, 'Member',         '2024-09-20'),
    (10, 2, 'Member',         '2025-09-10'),
    (12, 5, 'Vice President', '2023-09-15'),
    (14, 4, 'Member',         '2024-09-22');

-- ----------------------------------------------------------------------------
-- 6. INSERT LIBRARY BOOKS & LOANS
-- ----------------------------------------------------------------------------
INSERT INTO library_books (book_id, title, author, genre, published_year, copies_available) VALUES
    (1, 'Percy Jackson: The Lightning Thief', 'Rick Riordan',      'Fantasy',      2005, 3),
    (2, 'Python Crash Course',                'Eric Matthes',      'Technology',   2019, 2),
    (3, 'A Brief History of Time',            'Stephen Hawking',   'Science',      1988, 2),
    (4, 'The Hobbit',                         'J.R.R. Tolkien',    'Fantasy',      1937, 4),
    (5, 'Hidden Figures (Young Readers)',     'Margot Lee Shetterly', 'History',   2016, 2),
    (6, 'SQL Queries for Mere Mortals',       'John L. Viescas',   'Technology',   2018, 2),
    (7, 'Wonder',                             'R.J. Palacio',      'Fiction',      2012, 3),
    (8, 'The Hunger Games',                   'Suzanne Collins',   'Sci-Fi',       2008, 3);

INSERT INTO book_loans (book_id, student_id, borrow_date, due_date, return_date) VALUES
    (1, 3,  '2026-01-05', '2026-01-19', '2026-01-17'), -- Returned on time
    (2, 1,  '2026-01-10', '2026-01-24', '2026-01-28'), -- Returned 4 days late!
    (4, 6,  '2026-01-15', '2026-01-29', '2026-01-26'), -- Returned on time
    (6, 2,  '2026-02-01', '2026-02-15', NULL),         -- Still borrowed!
    (3, 8,  '2026-02-03', '2026-02-17', NULL),         -- Still borrowed!
    (8, 5,  '2026-01-20', '2026-02-03', NULL),         -- Overdue and still not returned!
    (7, 10, '2026-02-05', '2026-02-19', '2026-02-18'), -- Returned on time
    (1, 4,  '2026-02-10', '2026-02-24', NULL);         -- Still borrowed!

-- ----------------------------------------------------------------------------
-- 7. INSERT CANTEEN MENU & ORDERS
-- ----------------------------------------------------------------------------
INSERT INTO canteen_menu (item_id, item_name, category, price, calories, is_vegetarian) VALUES
    (1, 'Cheese Pizza Slice',    'Main',    3.50, 320, TRUE),
    (2, 'Chicken Wrap',          'Main',    4.75, 410, FALSE),
    (3, 'Veggie Burger',         'Main',    4.50, 380, TRUE),
    (4, 'Crispy Potato Wedges',  'Snack',   2.25, 260, TRUE),
    (5, 'Fresh Fruit Cup',       'Snack',   2.00, 110, TRUE),
    (6, 'Chocolate Milk',        'Drink',   1.50, 190, TRUE),
    (7, 'Mango Smoothie',        'Drink',   2.75, 210, TRUE),
    (8, 'Oatmeal Raisin Cookie', 'Dessert', 1.25, 180, TRUE);

INSERT INTO canteen_orders (student_id, item_id, quantity, order_date, total_amount) VALUES
    (1,  1, 2, '2026-02-02 12:15:00', 7.00),
    (1,  7, 1, '2026-02-02 12:15:30', 2.75),
    (2,  3, 1, '2026-02-02 12:20:00', 4.50),
    (3,  2, 1, '2026-02-02 12:25:00', 4.75),
    (4,  5, 1, '2026-02-03 12:10:00', 2.00),
    (5,  1, 1, '2026-02-03 12:18:00', 3.50),
    (5,  6, 2, '2026-02-03 12:18:15', 3.00),
    (8,  2, 1, '2026-02-04 12:12:00', 4.75),
    (8,  8, 2, '2026-02-04 12:12:30', 2.50),
    (1,  3, 1, '2026-02-05 12:14:00', 4.50),
    (2,  7, 2, '2026-02-05 12:19:00', 5.50),
    (6,  4, 1, '2026-02-06 12:05:00', 2.25),
    (7,  1, 2, '2026-02-06 12:22:00', 7.00),
    (10, 5, 1, '2026-02-06 12:30:00', 2.00),
    (12, 2, 1, '2026-02-06 12:35:00', 4.75),
    (14, 7, 1, '2026-02-09 12:15:00', 2.75);
