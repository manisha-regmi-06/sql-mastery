/*
===============================================================================
  MODULE 01 - FILE 01: CREATE DATABASE AND TABLES (DDL)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  KEY TERMS & DATA TYPES PRIMER (See Module 00 for full details):

  1. CONSTRAINTS & KEYS:
     - PRIMARY KEY     : Uniquely identifies each row; never NULL, never duplicated.
     - AUTO_INCREMENT  : MySQL automatically assigns 1, 2, 3... when inserting.
     - NOT NULL / NULL : Required vs. optional (unknown/missing values allowed).
     - UNIQUE          : Prevents duplicate values across rows in that column.
     - DEFAULT value   : Supplies a fallback value if omitted during INSERT.
     - FOREIGN KEY     : Links a column to a PRIMARY KEY in another table so
                         invalid/orphan IDs cannot be entered.
       * ON DELETE CASCADE  -> deleting the parent row also deletes child rows.
       * ON DELETE SET NULL -> deleting the parent sets child FK to NULL.
       * ON DELETE RESTRICT -> blocks deleting parent while child rows exist.

  2. DATA TYPES USED BELOW:
     - INT / TINYINT / SMALLINT : Whole numbers (TINYINT for small ranges like 6-9).
     - DECIMAL(p, s)            : Exact decimal numbers (p total digits, s decimals).
     - VARCHAR(n)               : Variable-length text up to `n` characters.
     - DATE / DATETIME / YEAR   : Calendar date, date+time, or 4-digit year.
     - TIMESTAMP                : UTC-aware timestamp for system logs.
     - BOOLEAN                  : TRUE (1) or FALSE (0).

  HOW TO RUN IN MYSQL WORKBENCH:
  Click the Execute icon (lightning bolt) to run the entire script.
===============================================================================
*/

-- Drop any existing copy of `school_mastery` for a clean reset, then recreate it.
-- `utf8mb4` supports full Unicode; `utf8mb4_unicode_ci` makes comparisons case-insensitive.
DROP DATABASE IF EXISTS school_mastery;

CREATE DATABASE school_mastery
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE school_mastery;


-- ============================================================================
-- TABLE 1: teachers
-- ============================================================================
CREATE TABLE teachers (
    teacher_id  INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    department  VARCHAR(50) NOT NULL,
    hire_date   DATE NOT NULL,
    salary      DECIMAL(10, 2) NOT NULL,
    mentor_id   INT NULL,

    CONSTRAINT fk_teacher_mentor
        FOREIGN KEY (mentor_id) REFERENCES teachers(teacher_id)
        ON DELETE SET NULL
);

-- Design Note: `mentor_id` is a self-referencing Foreign Key pointing back to
-- `teachers(teacher_id)`. Senior staff have `mentor_id = NULL`; if a mentor is
-- removed, `ON DELETE SET NULL` preserves the mentee record.


-- ============================================================================
-- TABLE 2: students
-- ============================================================================
CREATE TABLE students (
    student_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    nickname        VARCHAR(50) NULL,
    email           VARCHAR(100) NULL UNIQUE,
    grade_level     TINYINT NOT NULL,
    homeroom        VARCHAR(10) NOT NULL,
    date_of_birth   DATE NOT NULL,
    gpa             DECIMAL(3, 2) NULL,
    canteen_balance DECIMAL(8, 2) NOT NULL DEFAULT 20.00,
    enrolled_year   YEAR NOT NULL,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE
);

-- Design Note: `nickname`, `email`, and `gpa` intentionally allow NULL to
-- support NULL-handling exercises; `email` still enforces uniqueness when present.


-- ============================================================================
-- TABLE 3: courses
-- ============================================================================
CREATE TABLE courses (
    course_id    INT AUTO_INCREMENT PRIMARY KEY,
    course_code  VARCHAR(15) NOT NULL UNIQUE,
    course_name  VARCHAR(100) NOT NULL,
    department   VARCHAR(50) NOT NULL,
    teacher_id   INT NULL,
    room_number  VARCHAR(20) NOT NULL,
    credits      DECIMAL(3, 1) NOT NULL DEFAULT 1.0,
    max_capacity INT NOT NULL DEFAULT 30,

    CONSTRAINT fk_course_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
        ON DELETE SET NULL
);

-- Design Note: `teacher_id` allows NULL so courses can exist before an
-- instructor is assigned (used later for LEFT/RIGHT JOIN comparisons).


-- ============================================================================
-- TABLE 4: enrollments (Many-to-Many Bridge Table: students <-> courses)
-- ============================================================================
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id    INT NOT NULL,
    course_id     INT NOT NULL,
    semester      VARCHAR(20) NOT NULL,
    score         DECIMAL(5, 2) NULL,
    enrolled_date DATE NOT NULL,

    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE,

    CONSTRAINT uq_student_course_sem
        UNIQUE (student_id, course_id, semester)
);

-- Design Note: `uq_student_course_sem` allows retaking a course in a different
-- semester while blocking duplicate enrollments in the same semester.
-- `ON DELETE CASCADE` removes enrollments if a parent student/course is deleted.


-- ============================================================================
-- TABLE 5: school_clubs
-- ============================================================================
CREATE TABLE school_clubs (
    club_id     INT AUTO_INCREMENT PRIMARY KEY,
    club_name   VARCHAR(80) NOT NULL UNIQUE,
    category    VARCHAR(40) NOT NULL,
    advisor_id  INT NULL,
    meeting_day VARCHAR(20) NOT NULL,

    CONSTRAINT fk_club_advisor
        FOREIGN KEY (advisor_id) REFERENCES teachers(teacher_id)
        ON DELETE SET NULL
);


-- ============================================================================
-- TABLE 6: club_members (Composite Primary Key)
-- ============================================================================
CREATE TABLE club_members (
    student_id  INT NOT NULL,
    club_id     INT NOT NULL,
    role        VARCHAR(40) NOT NULL DEFAULT 'Member',
    joined_date DATE NOT NULL,

    PRIMARY KEY (student_id, club_id),

    CONSTRAINT fk_cm_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_cm_club
        FOREIGN KEY (club_id) REFERENCES school_clubs(club_id)
        ON DELETE CASCADE
);

-- Design Note: `PRIMARY KEY (student_id, club_id)` forms a Composite Primary Key
-- so a student can join multiple clubs, but never the same club twice.


-- ============================================================================
-- TABLE 7: library_books
-- ============================================================================
CREATE TABLE library_books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(150) NOT NULL,
    author           VARCHAR(100) NOT NULL,
    genre            VARCHAR(50) NOT NULL,
    published_year   SMALLINT NOT NULL,
    copies_available INT NOT NULL DEFAULT 1
);


-- ============================================================================
-- TABLE 8: book_loans
-- ============================================================================
CREATE TABLE book_loans (
    loan_id     INT AUTO_INCREMENT PRIMARY KEY,
    book_id     INT NOT NULL,
    student_id  INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date    DATE NOT NULL,
    return_date DATE NULL,

    CONSTRAINT fk_loan_book
        FOREIGN KEY (book_id) REFERENCES library_books(book_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_loan_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);

-- Design Note: `return_date IS NULL` represents a book currently checked out.


-- ============================================================================
-- TABLE 9: canteen_menu
-- ============================================================================
CREATE TABLE canteen_menu (
    item_id       INT AUTO_INCREMENT PRIMARY KEY,
    item_name     VARCHAR(80) NOT NULL UNIQUE,
    category      VARCHAR(40) NOT NULL,
    price         DECIMAL(6, 2) NOT NULL,
    calories      INT NOT NULL,
    is_vegetarian BOOLEAN NOT NULL DEFAULT FALSE
);


-- ============================================================================
-- TABLE 10: canteen_orders
-- ============================================================================
CREATE TABLE canteen_orders (
    order_id     INT AUTO_INCREMENT PRIMARY KEY,
    student_id   INT NOT NULL,
    item_id      INT NOT NULL,
    quantity     INT NOT NULL,
    order_date   DATETIME NOT NULL,
    total_amount DECIMAL(8, 2) NOT NULL,

    CONSTRAINT fk_order_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_order_item
        FOREIGN KEY (item_id) REFERENCES canteen_menu(item_id)
        ON DELETE RESTRICT
);

-- Design Note: `ON DELETE RESTRICT` prevents deleting a menu item that has
-- existing order history, preserving accurate financial records.


-- ============================================================================
-- TABLE 11: audit_log
-- ============================================================================
CREATE TABLE audit_log (
    log_id      INT AUTO_INCREMENT PRIMARY KEY,
    table_name  VARCHAR(50) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id   INT NULL,
    details     VARCHAR(255) NOT NULL,
    changed_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Design Note: `DEFAULT CURRENT_TIMESTAMP` records the exact time of each log entry.
