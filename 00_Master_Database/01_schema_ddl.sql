-- ============================================================================
-- FILE: 01_schema_ddl.sql
-- MODULE: 00_Master_Database
-- DIALECT: MySQL 8.0+
-- ============================================================================

DROP DATABASE IF EXISTS sql_mastery_db;
CREATE DATABASE sql_mastery_db
  CHARACTER SET utf8mb4           -- Supports all international characters, symbols & emojis
  COLLATE utf8mb4_unicode_ci;     -- Case-insensitive text comparison ('Nepal' = 'nepal')
/*
  WHAT THIS QUERY IS ABOUT:
  Deletes any old copy of 'sql_mastery_db' and creates a brand-new database.

  WHY IT IS USED:
  Guarantees a clean starting point and configures the database to store and
  compare international text properly without turning characters into '???'.
*/


USE sql_mastery_db;               -- Sets 'sql_mastery_db' as our active working database


-- 1. Departments Table
CREATE TABLE departments (
    department_id   INT AUTO_INCREMENT PRIMARY KEY,                    -- Auto-generates unique IDs (1, 2, 3...)
    department_name VARCHAR(50) NOT NULL UNIQUE,                       -- Required text; blocks duplicate names
    location        VARCHAR(50) NOT NULL,                              -- Required text up to 50 characters
    annual_budget   DECIMAL(12, 2) NOT NULL CHECK (annual_budget >= 0) -- Exact money; blocks negative numbers
);
/*
  WHAT THIS WHOLE TABLE IS ABOUT:
  Creates the 'departments' table to store company teams, their office cities,
  and their yearly budgets.

  WHY IT IS USED:
  Acts as our core lookup table for company teams, using PRIMARY KEY, UNIQUE,
  NOT NULL, and CHECK rules so invalid or duplicate departments cannot be saved.
*/


-- 2. Employees Table
CREATE TABLE employees (
    employee_id     INT AUTO_INCREMENT PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    job_title       VARCHAR(80) NOT NULL,
    department_id   INT,
    manager_id      INT NULL,                                          -- Allows NULL (the CEO has no manager)
    hire_date       DATE NOT NULL,                                     -- Calendar date in 'YYYY-MM-DD' format
    salary          DECIMAL(10, 2) NOT NULL CHECK (salary > 0),        -- Salary must be greater than zero
    bonus_pct       DECIMAL(4, 2) NULL,                                -- Optional bonus % (allows NULL/blank)
    CONSTRAINT fk_emp_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id) -- Must match a real department_id
        ON DELETE SET NULL,                                            -- Keeps employee if department is deleted
    CONSTRAINT fk_emp_manager
        FOREIGN KEY (manager_id) REFERENCES employees(employee_id)     -- Self-referencing link to manager
        ON DELETE SET NULL                                             -- Keeps employee if manager is deleted
);
/*
  WHAT THIS WHOLE TABLE IS ABOUT:
  Creates the 'employees' table to store staff profiles, salaries, hire dates,
  their department, and who their manager is.

  WHY IT IS USED:
  Foreign keys prevent "orphan" records (like assigning someone to a department
  that doesn't exist), while the self-referencing manager_id models reporting hierarchies.
*/


-- 3. Customers Table
CREATE TABLE customers (
    customer_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    city            VARCHAR(60) NOT NULL,
    country         VARCHAR(60) NOT NULL DEFAULT 'Nepal',              -- Auto-fills 'Nepal' if omitted
    loyalty_tier    ENUM('Bronze', 'Silver', 'Gold', 'Platinum') DEFAULT 'Bronze', -- Only allows these 4 values
    phone           VARCHAR(25) NULL,                                  -- Optional phone number
    signup_date     DATE NOT NULL
);
/*
  WHAT THIS WHOLE TABLE IS ABOUT:
  Creates the 'customers' table to store client contact details, locations,
  signup dates, and membership tiers.

  WHY IT IS USED:
  DEFAULT and ENUM keep data clean automatically—defaulting new signups to
  'Bronze' and blocking typos outside the 4 approved loyalty tier names.
*/


-- 4. Products Table
CREATE TABLE products (
    product_id      INT AUTO_INCREMENT PRIMARY KEY,
    sku             VARCHAR(20) NOT NULL UNIQUE,                       -- Unique Stock Keeping Unit code
    product_name    VARCHAR(100) NOT NULL,
    category        VARCHAR(50) NOT NULL,
    unit_price      DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0),   -- Selling price (>= 0)
    cost_price      DECIMAL(10, 2) NOT NULL CHECK (cost_price >= 0),   -- Wholesale cost (>= 0)
    stock_quantity  INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),-- Inventory count (defaults to 0)
    is_active       BOOLEAN NOT NULL DEFAULT TRUE                      -- TRUE (1) = active, FALSE (0) = discontinued
);
/*
  WHAT THIS WHOLE TABLE IS ABOUT:
  Creates the 'products' catalog with selling prices, cost prices, inventory
  counts, and active/discontinued status.

  WHY IT IS USED:
  Storing both unit_price and cost_price enables profit margin math, while
  is_active lets us retire old products without deleting historical order data.
*/


-- 5. Orders Table
CREATE TABLE orders (
    order_id        INT AUTO_INCREMENT PRIMARY KEY,
    customer_id     INT NOT NULL,
    sales_rep_id    INT NULL,
    order_date      DATETIME NOT NULL,                                 -- Exact date & time ('YYYY-MM-DD HH:MM:SS')
    status          ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled') NOT NULL DEFAULT 'Pending',
    shipping_fee    DECIMAL(8, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_ord_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)    -- Must belong to a real customer
        ON DELETE RESTRICT,                                            -- Blocks deleting a customer who has orders
    CONSTRAINT fk_ord_sales_rep
        FOREIGN KEY (sales_rep_id) REFERENCES employees(employee_id)   -- Must match a real employee
        ON DELETE SET NULL
);
/*
  WHAT THIS WHOLE TABLE IS ABOUT:
  Creates the 'orders' table to track each purchase header, order timestamp,
  assigned sales rep, shipping fee, and delivery status.

  WHY IT IS USED:
  ON DELETE RESTRICT protects financial history by stopping accidental deletion
  of customers who already have orders on record.
*/


-- 6. Order Items Table
CREATE TABLE order_items (
    order_item_id   INT AUTO_INCREMENT PRIMARY KEY,
    order_id        INT NOT NULL,
    product_id      INT NOT NULL,
    quantity        INT NOT NULL CHECK (quantity > 0),                 -- Must order at least 1 unit
    unit_price      DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0),
    discount_pct    DECIMAL(4, 2) NOT NULL DEFAULT 0.00 CHECK (discount_pct BETWEEN 0 AND 100), -- 0% to 100%
    CONSTRAINT fk_item_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id)             -- Must belong to a real order
        ON DELETE CASCADE,                                             -- Deletes items if parent order is deleted
    CONSTRAINT fk_item_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)       -- Must match a real product
        ON DELETE RESTRICT
);
/*
  WHAT THIS WHOLE TABLE IS ABOUT:
  Creates 'order_items' to list every individual product, quantity, price, and
  discount inside each customer order.

  WHY IT IS USED:
  Bridges orders and products (one order can hold multiple products), while
  ON DELETE CASCADE cleans up line items automatically if an order is removed.
*/