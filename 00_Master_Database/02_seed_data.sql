-- ============================================================================
-- FILE: 02_seed_data.sql
-- MODULE: 00_Master_Database
-- DIALECT: MySQL 8.0+
-- ============================================================================

USE sql_mastery_db;               -- Selects our practice database


-- 1. Seed Departments
INSERT INTO departments (department_name, location, annual_budget) VALUES -- Skips department_id (auto-counted)
('Executive',   'Kathmandu', 500000.00), -- ID 1
('Engineering', 'Kathmandu', 420000.00), -- ID 2
('Sales',       'Pokhara',   300000.00), -- ID 3
('Marketing',   'Lalitpur',  180000.00), -- ID 4
('Operations',  'Butwal',    220000.00), -- ID 5
('Research',    'Lalitpur',  150000.00); -- ID 6 (intentionally has 0 employees for LEFT JOIN practice)
/*
  WHAT THIS QUERY IS ABOUT:
  Inserts 6 company departments and their budgets into the 'departments' table.

  WHY IT IS USED:
  Populates our core teams and deliberately includes one empty department ('Research')
  so learners can practice finding unmatched rows in later JOIN modules.
*/


-- 2. Seed Employees
INSERT INTO employees (first_name, last_name, email, job_title, department_id, manager_id, hire_date, salary, bonus_pct) VALUES
('Aarav',   'Sharma',   'aarav.sharma@company.com',   'Chief Executive Officer', 1, NULL, '2021-01-15', 145000.00, 20.00), -- ID 1 (CEO, no manager)
('Sita',    'Adhikari', 'sita.adhikari@company.com',  'VP of Engineering',       2, 1,    '2021-03-10', 115000.00, 15.00), -- ID 2 (reports to 1)
('Rohan',   'Thapa',    'rohan.thapa@company.com',    'Sales Director',          3, 1,    '2021-06-01', 105000.00, 18.00), -- ID 3 (reports to 1)
('Priya',   'Gurung',   'priya.gurung@company.com',   'Marketing Manager',       4, 1,    '2022-02-14',  88000.00, 10.00), -- ID 4 (reports to 1)
('Bikash',  'Karki',    'bikash.karki@company.com',   'Senior Data Engineer',    2, 2,    '2022-05-20',  92000.00, 12.00), -- ID 5 (reports to 2)
('Anisha',  'Poudel',   'anisha.poudel@company.com',  'Backend Developer',       2, 2,    '2023-01-09',  76000.00, NULL),  -- ID 6 (NULL bonus)
('Nabin',   'Shrestha', 'nabin.shrestha@company.com', 'Senior Account Exec',     3, 3,    '2022-08-15',  74000.00, 15.00), -- ID 7 (reports to 3)
('Kavita',  'Rai',      'kavita.rai@company.com',     'Account Executive',       3, 3,    '2023-04-03',  62000.00, 10.00), -- ID 8 (reports to 3)
('Suresh',  'Tamang',   'suresh.tamang@company.com',  'Operations Lead',         5, 1,    '2022-11-01',  79000.00, NULL),  -- ID 9 (NULL bonus)
('Deepa',   'Lama',     'deepa.lama@company.com',     'Junior Analyst',          5, 9,    '2024-02-19',  52000.00, NULL);  -- ID 10 (reports to 9)
/*
  WHAT THIS QUERY IS ABOUT:
  Inserts 10 employees with salaries, hire dates, departments, and reporting lines.

  WHY IT IS USED:
  Managers are inserted before their direct reports so manager_id foreign keys
  resolve cleanly, and NULL bonuses give realistic edge cases for NULL practice.
*/


-- 3. Seed Customers
INSERT INTO customers (full_name, email, city, country, loyalty_tier, phone, signup_date) VALUES
('Himalayan Tech Pvt Ltd', 'procurement@himtech.com',  'Kathmandu', 'Nepal', 'Platinum', '+977-9801000001', '2023-01-12'),
('Everest Retail Group',   'orders@everestretail.com', 'Pokhara',   'Nepal', 'Gold',     '+977-9801000002', '2023-03-05'),
('Lumbini Traders',        'info@lumbitraders.com',    'Butwal',    'Nepal', 'Silver',   NULL,              '2023-05-18'), -- NULL phone
('Patan Artisans Co',      'hello@patanartisans.com',  'Lalitpur',  'Nepal', 'Gold',     '+977-9801000004', '2023-07-22'),
('Annapurna Treks',        'gear@annapurnatreks.com',  'Pokhara',   'Nepal', 'Bronze',   NULL,              '2023-09-10'), -- NULL phone
('Bagmati Logistics',      'ops@bagmatilogistics.com', 'Kathmandu', 'Nepal', 'Silver',   '+977-9801000006', '2024-01-08'),
('Chitwan Agro Exports',   'sales@chitwanagro.com',    'Bharatpur', 'Nepal', 'Bronze',   '+977-9801000007', '2024-03-14'),
('Mustang Adventure Hub',  'team@mustanghub.com',      'Jomsom',    'Nepal', 'Bronze',   NULL,              '2024-06-01'); -- Customer 8 has 0 orders
/*
  WHAT THIS QUERY IS ABOUT:
  Inserts 8 business customers across different Nepali cities and loyalty tiers.

  WHY IT IS USED:
  Provides varied cities, NULL phone numbers, and one customer with zero orders
  (ID 8) so students can practice filtering and inactive-customer queries.
*/


-- 4. Seed Products
INSERT INTO products (sku, product_name, category, unit_price, cost_price, stock_quantity, is_active) VALUES
('ELEC-101', 'ProBook Laptop 15"',       'Electronics', 1200.00, 850.00, 25, TRUE),
('ELEC-102', 'UltraWide Monitor 27"',    'Electronics',  420.00, 290.00, 40, TRUE),
('ELEC-103', 'Mechanical Keyboard RGB',  'Electronics',  110.00,  55.00, 85, TRUE),
('ELEC-104', 'Wireless Ergonomic Mouse', 'Electronics',   65.00,  28.00, 120, TRUE),
('FURN-201', 'ErgoMesh Office Chair',    'Furniture',    340.00, 190.00, 18, TRUE),
('FURN-202', 'Standing Desk Frame',      'Furniture',    480.00, 310.00, 12, TRUE),
('OFFC-301', 'USB-C Docking Station',    'Accessories',  150.00,  80.00, 50, TRUE),
('OFFC-302', 'Noise-Cancelling Headset', 'Accessories',  210.00, 115.00, 30, TRUE),
('OFFC-303', 'Webcam 4K Studio',         'Accessories',  175.00,  95.00,  0, FALSE), -- Discontinued product
('OFFC-304', 'Laptop Aluminum Stand',    'Accessories',   45.00,  18.00, 95, TRUE);  -- Never ordered yet
/*
  WHAT THIS QUERY IS ABOUT:
  Inserts 10 products across 3 categories with selling prices, costs, and stock counts.

  WHY IT IS USED:
  Includes discontinued (ID 9) and unpurchased (ID 10) items so learners can
  practice boolean filters, profit calculations, and inventory queries.
*/


-- 5. Seed Orders
INSERT INTO orders (customer_id, sales_rep_id, order_date, status, shipping_fee) VALUES
(1, 7, '2024-01-20 10:15:00', 'Delivered', 25.00),
(2, 7, '2024-02-05 14:30:00', 'Delivered', 30.00),
(1, 7, '2024-02-18 09:45:00', 'Delivered',  0.00),
(3, 8, '2024-03-02 16:10:00', 'Delivered', 20.00),
(4, 8, '2024-03-15 11:20:00', 'Shipped',   15.00),
(5, 7, '2024-04-01 13:05:00', 'Cancelled', 25.00),
(2, 8, '2024-04-19 15:50:00', 'Delivered', 30.00),
(6, 7, '2024-05-07 10:00:00', 'Delivered', 15.00),
(1, 7, '2024-05-25 17:25:00', 'Shipped',    0.00),
(7, 8, '2024-06-10 12:40:00', 'Pending',   20.00);
/*
  WHAT THIS QUERY IS ABOUT:
  Inserts 10 orders placed between January and June 2024.

  WHY IT IS USED:
  Links customers and sales reps across all 4 order statuses ('Delivered',
  'Shipped', 'Cancelled', 'Pending') for date, status, and JOIN exercises.
*/


-- 6. Seed Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct) VALUES
(1, 1, 3, 1200.00, 5.00),  -- Order 1: 3 Laptops at 5% discount
(1, 3, 3,  110.00, 0.00),
(1, 4, 3,   65.00, 0.00),
(2, 2, 4,  420.00, 10.00), -- Order 2: 4 Monitors at 10% discount
(2, 7, 4,  150.00, 0.00),
(3, 5, 5,  340.00, 8.00),
(3, 6, 2,  480.00, 5.00),
(4, 3, 6,  110.00, 0.00),
(4, 4, 6,   65.00, 5.00),
(5, 8, 3,  210.00, 0.00),
(6, 1, 1, 1200.00, 0.00),  -- Belongs to cancelled Order 6
(7, 1, 2, 1200.00, 10.00),
(7, 2, 2,  420.00, 5.00),
(8, 7, 5,  150.00, 12.00),
(9, 6, 3,  480.00, 0.00),
(9, 8, 4,  210.00, 5.00),
(10, 4, 10, 65.00, 0.00);  -- Belongs to pending Order 10
/*
  WHAT THIS QUERY IS ABOUT:
  Inserts 17 product line items across the 10 customer orders.

  WHY IT IS USED:
  Lets learners practice revenue calculations with discounts, aggregations,
  and multi-table JOINs across orders and products.
*/