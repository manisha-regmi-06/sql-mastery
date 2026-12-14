/*
===============================================================================
  MODULE 10 - LESSON 02: CONSTRAINTS (GUARDRAILS FOR CLEAN DATA)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Enforce rules right inside the database so bad data is IMPOSSIBLE to save!
    - PRIMARY KEY : Unique ID, never NULL
    - FOREIGN KEY : Must match an existing ID in a parent table
        * ON DELETE CASCADE  -> delete child rows if parent is deleted
        * ON DELETE SET NULL -> keep child rows, set FK to NULL
        * ON DELETE RESTRICT -> block deleting parent if children exist!
    - UNIQUE      : No duplicates allowed
    - NOT NULL    : Must have a value
    - CHECK       : Custom rule (supported & enforced in MySQL 8.0.16+!)
    - DEFAULT     : Automatic value if omitted during INSERT
===============================================================================
*/

USE school_mastery;

DROP TABLE IF EXISTS demo_homework_submissions;
DROP TABLE IF EXISTS demo_assignments;

-- Parent table: assignments
CREATE TABLE demo_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    title         VARCHAR(100) NOT NULL,
    max_points    INT NOT NULL DEFAULT 100,
    due_date      DATE NOT NULL,
    CONSTRAINT chk_max_points CHECK (max_points > 0 AND max_points <= 500)
);

-- Child table: homework submissions referencing assignments AND students!
CREATE TABLE demo_homework_submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id INT NOT NULL,
    student_id    INT NOT NULL,
    points_earned DECIMAL(5, 2) NULL,
    status        VARCHAR(20) NOT NULL DEFAULT 'Submitted',

    -- A student can only submit once per assignment:
    CONSTRAINT uq_student_assignment UNIQUE (assignment_id, student_id),

    -- Score cannot be negative!
    CONSTRAINT chk_points_non_negative CHECK (points_earned >= 0),

    -- Foreign Key to assignments (if assignment deleted, delete its submissions too)
    CONSTRAINT fk_sub_assignment
        FOREIGN KEY (assignment_id) REFERENCES demo_assignments(assignment_id)
        ON DELETE CASCADE,

    -- Foreign Key to real `students` table
    CONSTRAINT fk_sub_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);

/*
  LINE-BY-LINE EXPLANATION (Table-Level Constraints):
  - `CONSTRAINT uq_student_assignment UNIQUE (assignment_id, student_id)`:
      Allows many submissions per assignment AND per student, but blocks duplicate
      submissions by the same student for the same assignment.
  - `CONSTRAINT chk_points_non_negative CHECK (points_earned >= 0)`:
      Enforced automatically on every INSERT and UPDATE in MySQL 8.0.16+.
  - `ON DELETE CASCADE` on both Foreign Keys:
      If an assignment or student is deleted, orphaned homework submissions are
      cleaned up automatically.
*/

-- Insert valid data
INSERT INTO demo_assignments (title, max_points, due_date)
VALUES ('SQL Basics Worksheet #1', 100, '2026-02-20');

INSERT INTO demo_homework_submissions (assignment_id, student_id, points_earned)
VALUES (1, 1, 98.50), (1, 2, 95.00);

SELECT * FROM demo_homework_submissions;

-- TRY BREAKING A CHECK CONSTRAINT (Uncomment to test—MySQL 8.0 blocks it!):
-- INSERT INTO demo_homework_submissions (assignment_id, student_id, points_earned)
-- VALUES (1, 3, -10.00);  -- Error 3819: Check constraint 'chk_points_non_negative' is violated!

-- Clean up demo tables (Child first, then Parent!)
DROP TABLE IF EXISTS demo_homework_submissions;
DROP TABLE IF EXISTS demo_assignments;
