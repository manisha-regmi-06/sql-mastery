# 02. Keys, Constraints & Table Relationships

A relational database does not just dump data into random tables—it enforces **rules (constraints)** and connects tables together through **keys** so your data stays accurate and consistent.

---

## 1. Keys Explained

### Primary Key (`PRIMARY KEY`)
A **Primary Key** is the unique ID badge of every row in a table.
- Every value in a Primary Key column **must be unique** (no duplicates).
- It **cannot be `NULL`** (every row must have an ID).
- Each table can have **only one** Primary Key (though it can span two columns—called a **Composite Primary Key**, such as `(student_id, club_id)` in `club_members` so a student cannot join the exact same club twice).

### `AUTO_INCREMENT`
In MySQL, adding `AUTO_INCREMENT` to an integer `PRIMARY KEY` tells MySQL:
> *"When a new row is inserted without specifying an ID, automatically assign the next number (`1`, `2`, `3`, ...)."*

You never have to manually guess the next available student ID or order ID.

### Foreign Key (`FOREIGN KEY`)
A **Foreign Key** is a column in one table (the **child** table) that points to the `PRIMARY KEY` in another table (the **parent** table).
- Example: `enrollments.student_id` is a Foreign Key pointing to `students.student_id`.
- **Why it matters (Referential Integrity):** MySQL will **block** you from inserting an enrollment for `student_id = 999` if student `999` does not exist in `students`!

#### What Happens When a Parent Row Is Deleted? (`ON DELETE` Rules)
When defining a `FOREIGN KEY`, you tell MySQL how to behave if the referenced parent row is ever deleted:

| Clause | Behavior | When to Use It |
| :--- | :--- | :--- |
| **`ON DELETE CASCADE`** | Automatically deletes all matching child rows too. | If a student record is deleted, delete their `enrollments` and `club_members` rows (an enrollment without a student makes no sense). |
| **`ON DELETE SET NULL`** | Keeps the child row, but sets its Foreign Key column to `NULL`. | If a teacher leaves and is removed from `teachers`, keep the `courses` row and set `courses.teacher_id = NULL` ("teacher unassigned"). |
| **`ON DELETE RESTRICT`** *(default)* | Blocks deleting the parent row as long as any child row still references it. | Prevent deleting a `canteen_menu` item if `canteen_orders` still reference that item for historical sales records. |

---

## 2. Column & Table Constraints (Data Guardrails)

| Constraint | What It Enforces | Example |
| :--- | :--- | :--- |
| **`NOT NULL`** | The column cannot be left empty (`NULL`). | `first_name VARCHAR(50) NOT NULL` |
| **`UNIQUE`** | No two rows can have the exact same value (note: multiple `NULL`s are allowed in MySQL). | `email VARCHAR(100) UNIQUE` |
| **`DEFAULT value`** | Automatically fills in `value` if you omit the column during `INSERT`. | `canteen_balance DECIMAL(8, 2) DEFAULT 20.00` |
| **`CHECK (condition)`** | Enforces a custom logical rule on values (supported & enforced in MySQL 8.0.16+). | `CHECK (gpa >= 0.00 AND gpa <= 4.00)` |
| **Composite `UNIQUE (a, b)`** | Individual values may repeat, but the *combination* `(a, b)` must be unique. | `UNIQUE (student_id, course_id, semester)` prevents enrolling in the same course twice in the same semester. |

---

## 3. Types of Table Relationships

Every connection between two tables falls into one of three relationship patterns:

### 1. One-to-Many (`1:N`) — *Most Common*
One parent row connects to **many** child rows, while each child row points to **one** parent row.
- Example in `school_mastery`:
  - One `teacher` teaches **many** `courses` (`teachers.teacher_id` -> `courses.teacher_id`).
  - One `student` places **many** `canteen_orders` (`students.student_id` -> `canteen_orders.student_id`).
- **Rule:** The Foreign Key always lives on the **"Many"** side!

### 2. Many-to-Many (`M:N`)
Many rows in Table A can connect to many rows in Table B.
- Example in `school_mastery`:
  - One `student` can join **many** `school_clubs`, AND one `club` has **many** `students`.
  - One `student` takes **many** `courses`, AND one `course` has **many** `students`.
- **Rule:** Relational databases cannot link `M:N` directly in two tables—you always create a **bridge (junction) table** in the middle (`club_members`, `enrollments`) containing Foreign Keys to both sides!

### 3. Self-Referencing (`1:N` Inside the Same Table)
A Foreign Key can point back to the **same table**!
- Example in `school_mastery`:
  - `teachers.mentor_id` references `teachers.teacher_id` to model which senior teacher mentors which newer teacher.

---

## 4. Visual Map of `school_mastery`

```
teachers (teacher_id PK, mentor_id FK -> teachers.teacher_id)
   ├──< courses (course_id PK, teacher_id FK)
   └──< school_clubs (club_id PK, advisor_id FK)

students (student_id PK)
   ├──< enrollments (enrollment_id PK, student_id FK, course_id FK) >── courses
   ├──< club_members (PK: student_id FK, club_id FK) >───────────────── school_clubs
   ├──< book_loans (loan_id PK, student_id FK, book_id FK) >─────────── library_books
   └──< canteen_orders (order_id PK, student_id FK, item_id FK) >────── canteen_menu
```
*(Legend: `──<` means "One-to-Many", `PK` = Primary Key, `FK` = Foreign Key)*
