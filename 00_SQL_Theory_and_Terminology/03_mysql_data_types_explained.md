# 03. MySQL Data Types Explained

When creating a table, every column must declare a **data type**. Choosing the right data type saves storage space, prevents invalid inputs (like storing letters in a GPA column), and ensures math and sorting behave properly.

---

## 1. Numeric Types (Whole Numbers & Decimals)

### Whole Numbers (Integers)
| Type | Storage | Signed Range | Typical Use |
| :--- | :--- | :--- | :--- |
| **`TINYINT`** | 1 byte | `-128` to `127` | Small numbers like `grade_level` (`6`, `7`, `8`, `9`) |
| **`SMALLINT`** | 2 bytes | `-32,768` to `32,767` | `published_year` (`1937`, `2025`), quantities |
| **`INT`** | 4 bytes | `-2.14B` to `2.14B` | Standard IDs (`student_id`, `course_id`, `calories`) |
| **`BIGINT`** | 8 bytes | Huge (`±9 quintillion`) | Large-scale transaction IDs or view counts |

> **Tip:** Adding `UNSIGNED` (e.g., `INT UNSIGNED`) disallows negative numbers and doubles the positive range.

### Exact Decimals vs. Approximate Floats
| Type | Behavior | Typical Use |
| :--- | :--- | :--- |
| **`DECIMAL(p, s)`** | **Exact** fixed-point decimal. `p` = total digits, `s` = digits after the decimal point. | **Money & GPAs!** E.g., `DECIMAL(10, 2)` holds up to `99999999.99`; `DECIMAL(3, 2)` holds `0.00` to `9.99` (like `3.92`). |
| **`FLOAT` / `DOUBLE`** | Approximate floating-point numbers (tiny binary rounding differences can occur). | Scientific measurements, coordinates—**never** use for money! |

---

## 2. Text (String) Types

| Type | Behavior | Typical Use |
| :--- | :--- | :--- |
| **`CHAR(n)`** | Fixed-length string (always reserves `n` characters). | Codes of fixed length (e.g., `CHAR(2)` for state codes or `CHAR(6)` for locker codes). |
| **`VARCHAR(n)`** | Variable-length string up to `n` characters (only stores what you actually enter). | Names, emails, titles, addresses (`VARCHAR(50)`, `VARCHAR(150)`). |
| **`TEXT`** | Large text blocks (up to 65,535 bytes). | Long descriptions, essays, notes. |
| **`ENUM('A','B')`** | Restricts the column to a predefined list of allowed string values. | Fixed options like `ENUM('North', 'South', 'East', 'West')`. |

---

## 3. Date & Time Types

| Type | Format | Typical Use |
| :--- | :--- | :--- |
| **`DATE`** | `'YYYY-MM-DD'` | Birthdays (`'2012-03-14'`), `hire_date`, `due_date`. |
| **`TIME`** | `'HH:MM:SS'` | Class bell schedule, duration. |
| **`DATETIME`** | `'YYYY-MM-DD HH:MM:SS'` | Exact event date & time (`order_date` in `canteen_orders`). |
| **`TIMESTAMP`** | `'YYYY-MM-DD HH:MM:SS'` (UTC-aware) | System audit timestamps (`changed_at DEFAULT CURRENT_TIMESTAMP`). |
| **`YEAR`** | `YYYY` | 4-digit year (`enrolled_year` like `2024`). |

---

## 4. Boolean & Modern Semi-Structured Types

| Type | How MySQL Stores It | Typical Use |
| :--- | :--- | :--- |
| **`BOOLEAN`** | Stored internally as `TINYINT(1)` where `TRUE = 1` and `FALSE = 0`. | Flags like `is_active` or `is_vegetarian`. |
| **`JSON`** | Stores validated JSON documents with fast extraction operators (`->`, `->>`). | Flexible settings, tags, or nested metadata (covered in Module 12). |

---

## 5. Character Set & Collation (`utf8mb4`)
When creating `school_mastery`, you will see:
```sql
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
```
- **`utf8mb4`**: Supports all international alphabets, accents, and symbols/emojis cleanly (always prefer `utf8mb4` over older `utf8`/`utf8mb3`).
- **`_ci` (Case-Insensitive)**: `'Patel' = 'patel'` evaluates to `TRUE` during comparisons and `LIKE` searches.
