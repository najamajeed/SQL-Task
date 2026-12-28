-- =====================================================
-- TEACHING DATABASE: company_db
-- Tables: departments (6 rows), employees (30 rows)
-- Safe to re-run any time: it resets everything.
-- Note: no PRIMARY KEY / FOREIGN KEY on purpose.
--       Learners add them on Day 6 and Day 7.
-- =====================================================

DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;
USE company_db;

-- -----------------------------------------------------
-- departments
-- Note: Legal (60) has no employees (useful for joins)
-- -----------------------------------------------------
CREATE TABLE departments (
    department_id   INT,
    department_name VARCHAR(30),
    location        VARCHAR(30)
);

INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'HR',        'Kochi'),
(20, 'Finance',   'Mumbai'),
(30, 'IT',        'Bengaluru'),
(40, 'Sales',     'Chennai'),
(50, 'Marketing', 'Delhi'),
(60, 'Legal',     'Kochi');

-- -----------------------------------------------------
-- employees
-- Notes:
--  * manager_id points to another employee_id (self join, Day 9)
--  * Arun Menon (MD) has no manager and no department (NULLs)
--  * commission is NULL for most people (NULL practice)
--  * job_title and city repeat (DISTINCT, GROUP BY practice)
-- -----------------------------------------------------
CREATE TABLE employees (
    employee_id   INT,
    first_name    VARCHAR(30),
    last_name     VARCHAR(30),
    email         VARCHAR(60),
    job_title     VARCHAR(40),
    department_id INT,
    salary        DECIMAL(10,2),
    commission    DECIMAL(8,2),
    hire_date     DATE,
    city          VARCHAR(30),
    manager_id    INT
);

INSERT INTO employees
(employee_id, first_name, last_name, email, job_title, department_id, salary, commission, hire_date, city, manager_id) VALUES
-- Top management
(1,  'Arun',      'Menon',        'arun.menon@company.com',        'Managing Director',    NULL, 250000.00, NULL,    '2018-01-15', 'Kochi',     NULL),
-- Department managers
(2,  'Priya',     'Nair',         'priya.nair@company.com',        'HR Manager',           10,    90000.00, NULL,    '2018-06-01', 'Kochi',     1),
(3,  'Suresh',    'Kumar',        'suresh.kumar@company.com',      'Finance Manager',      20,   110000.00, NULL,    '2018-03-12', 'Mumbai',    1),
(4,  'Anita',     'Sharma',       'anita.sharma@company.com',      'IT Manager',           30,   140000.00, NULL,    '2018-02-20', 'Bengaluru', 1),
(5,  'Rajesh',    'Iyer',         'rajesh.iyer@company.com',       'Sales Manager',        40,   120000.00, 10000.00,'2019-01-10', 'Chennai',   1),
(6,  'Meera',     'Pillai',       'meera.pillai@company.com',      'Marketing Manager',    50,   115000.00, NULL,    '2019-04-05', 'Delhi',     1),
-- HR team
(7,  'Divya',     'Thomas',       'divya.thomas@company.com',      'HR Executive',         10,    45000.00, NULL,    '2020-07-13', 'Kochi',     2),
(8,  'Kiran',     'Das',          'kiran.das@company.com',         'HR Executive',         10,    47000.00, NULL,    '2021-02-01', 'Chennai',   2),
(9,  'Sneha',     'George',       'sneha.george@company.com',      'Recruiter',            10,    42000.00, NULL,    '2022-09-19', 'Kochi',     2),
-- Finance team
(10, 'Vikram',    'Rao',          'vikram.rao@company.com',        'Accountant',           20,    60000.00, NULL,    '2019-08-26', 'Mumbai',    3),
(11, 'Lakshmi',   'Menon',        'lakshmi.menon@company.com',     'Accountant',           20,    62000.00, NULL,    '2020-01-06', 'Mumbai',    3),
(12, 'Farhan',    'Ali',          'farhan.ali@company.com',        'Financial Analyst',    20,    70000.00, NULL,    '2021-06-14', 'Delhi',     3),
(13, 'Neha',      'Joshi',        'neha.joshi@company.com',        'Accountant',           20,    58000.00, NULL,    '2023-03-27', 'Mumbai',    3),
-- IT team
(14, 'Rohit',     'Verma',        'rohit.verma@company.com',       'Software Developer',   30,    85000.00, NULL,    '2020-10-12', 'Bengaluru', 4),
(15, 'Aisha',     'Khan',         'aisha.khan@company.com',        'Software Developer',   30,    90000.00, NULL,    '2019-11-04', 'Bengaluru', 4),
(16, 'Sanjay',    'Pillai',       'sanjay.pillai@company.com',     'Data Analyst',         30,    75000.00, NULL,    '2021-08-09', 'Kochi',     4),
(17, 'Deepa',     'Nair',         'deepa.nair@company.com',        'Data Analyst',         30,    72000.00, NULL,    '2022-05-16', 'Chennai',   4),
(18, 'Manoj',     'Kumar',        'manoj.kumar@company.com',       'System Admin',         30,    65000.00, NULL,    '2020-03-02', 'Bengaluru', 4),
(19, 'Tara',      'Singh',        'tara.singh@company.com',        'Software Developer',   30,    95000.00, NULL,    '2018-09-17', 'Bengaluru', 4),
-- Sales team
(20, 'Ajay',      'Patel',        'ajay.patel@company.com',        'Sales Executive',      40,    50000.00, 5000.00, '2021-01-18', 'Chennai',   5),
(21, 'Ritu',      'Sharma',       'ritu.sharma@company.com',       'Sales Executive',      40,    52000.00, 6000.00, '2020-09-28', 'Chennai',   5),
(22, 'Bijoy',     'Thomas',       'bijoy.thomas@company.com',      'Sales Executive',      40,    48000.00, NULL,    '2022-02-07', 'Delhi',     5),
(23, 'Pooja',     'Reddy',        'pooja.reddy@company.com',       'Sales Executive',      40,    51000.00, 4500.00, '2023-06-12', 'Chennai',   5),
(24, 'Imran',     'Sheikh',       'imran.sheikh@company.com',      'Sales Associate',      40,    38000.00, NULL,    '2024-01-08', 'Kochi',     5),
-- Marketing team
(25, 'Nisha',     'Mathew',       'nisha.mathew@company.com',      'Content Writer',       50,    46000.00, NULL,    '2022-11-21', 'Delhi',     6),
(26, 'Gokul',     'Raj',          'gokul.raj@company.com',         'SEO Specialist',       50,    55000.00, NULL,    '2021-04-19', 'Delhi',     6),
(27, 'Hema',      'Krishnan',     'hema.krishnan@company.com',     'Designer',             50,    53000.00, NULL,    '2020-12-07', 'Kochi',     6),
(28, 'Joel',      'Varghese',     'joel.varghese@company.com',     'Marketing Executive',  50,    49000.00, NULL,    '2023-09-04', 'Bengaluru', 6),
-- Recent IT hires
(29, 'Karthik',   'Subramanian',  'karthik.subramanian@company.com','Software Developer', 30,    82000.00, NULL,    '2024-07-15', 'Kochi',     4),
(30, 'Salma',     'Beevi',        'salma.beevi@company.com',       'Data Analyst',         30,    70000.00, NULL,    '2025-02-03', 'Bengaluru', 4);

-- Quick check (optional)
select * FROM employees;
SELECT COUNT(*) FROM employees;    -- expect 30
select * FROM departments;
SELECT COUNT(*) FROM departments;  -- expect 6
