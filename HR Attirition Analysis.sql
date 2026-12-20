CREATE DATABASE HR_Workforce_Analysis ;
USE HR_Workforce_Analysis ;


CREATE TABLE compensation_changes (
    change_id INT PRIMARY KEY,
    employee_id INT,
    effective_date DATE,
    reason VARCHAR(100),
    job_id INT,
    pay_basis VARCHAR(50),
    previous_pay DECIMAL(12,2),
    new_pay DECIMAL(12,2)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/compensation_changes.csv'
INTO TABLE compensation_changes
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    change_id,
    employee_id,
    effective_date,
    reason,
    job_id,
    pay_basis,
    @previous_pay,
    @new_pay
)
SET
    previous_pay = NULLIF(@previous_pay, ''),
    new_pay = NULLIF(@new_pay, '');
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT COUNT(*) AS total_records
FROM compensation_changes;

USE hr_workforce_analytics;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    band_family VARCHAR(100)
);

LOAD DATA INFILE
"C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/departments.csv"
INTO TABLE departments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_departments
FROM departments;

SELECT department_id, COUNT(*)
FROM departments
GROUP BY department_id
HAVING COUNT(*) > 1;

USE hr_workforce_analytics;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    gender VARCHAR(30),
    birth_date DATE,
    work_email VARCHAR(150),
    hire_date DATE,
    employment_type VARCHAR(50),
    job_id INT,
    department_id INT,
    location_id INT,
    work_state VARCHAR(100),
    manager_id INT,
    commute_km DECIMAL(8,2),
    pay_basis VARCHAR(50),
    current_pay DECIMAL(12,2),
    k401_deferral_pct DECIMAL(5,2),
    medical_plan VARCHAR(100),
    status VARCHAR(50),
    termination_date DATE,
    termination_type VARCHAR(100),
    termination_reason VARCHAR(255)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/employees.csv'
INTO TABLE employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    employee_id,
    first_name,
    last_name,
    gender,
    birth_date,
    work_email,
    hire_date,
    employment_type,
    job_id,
    department_id,
    location_id,
    work_state,
    @manager_id,
    commute_km,
    pay_basis,
    current_pay,
    k401_deferral_pct,
    medical_plan,
    status,
    @termination_date,
    termination_type,
    termination_reason
)
SET
    manager_id = NULLIF(@manager_id, ''),
    termination_date = NULLIF(@termination_date, '');
    
    SELECT COUNT(*) FROM employees;
    
    USE hr_workforce_analytics;

CREATE TABLE employment_history (
    event_id INT PRIMARY KEY,
    employee_id INT,
    event_date DATE,
    event_type VARCHAR(100),
    reason VARCHAR(255),
    from_job_id INT,
    to_job_id INT,
    from_location_id INT,
    to_location_id INT,
    from_manager_id INT,
    to_manager_id INT
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/employment_history.csv'
INTO TABLE employment_history
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    event_id,
    employee_id,
    event_date,
    event_type,
    reason,
    @from_job_id,
    @to_job_id,
    @from_location_id,
    @to_location_id,
    @from_manager_id,
    @to_manager_id
)
SET
    from_job_id = NULLIF(@from_job_id, ''),
    to_job_id = NULLIF(@to_job_id, ''),
    from_location_id = NULLIF(@from_location_id, ''),
    to_location_id = NULLIF(@to_location_id, ''),
    from_manager_id = NULLIF(@from_manager_id, ''),
    to_manager_id = NULLIF(@to_manager_id, '');
    
    SELECT COUNT(*) AS total_records
FROM employment_history;

USE hr_workforce_analytics;

CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(150),
    department_id INT,
    grade VARCHAR(20),
    band_family VARCHAR(100),
    pay_type VARCHAR(50),
    exempt VARCHAR(20),
    track VARCHAR(100),
    level VARCHAR(50)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/jobs.csv'
INTO TABLE jobs
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_records
FROM jobs;

SELECT * FROM jobs
LIMIT 10;

USE hr_workforce_analytics;

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(150),
    city VARCHAR(100),
    state VARCHAR(100),
    location_type VARCHAR(50)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/locations.csv'
INTO TABLE locations
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) AS total_records
FROM locations;

SELECT *
FROM locations
LIMIT 10;

USE hr_workforce_analytics;

CREATE TABLE pay_bands (
    pay_band_id INT PRIMARY KEY,
    grade VARCHAR(20),
    band_family VARCHAR(100),
    year INT,
    pay_basis VARCHAR(50),
    band_min DECIMAL(12,2),
    band_midpoint DECIMAL(12,2),
    band_max DECIMAL(12,2)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/pay_bands.csv'
INTO TABLE pay_bands
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

USE hr_workforce_analytics;

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_year INT,
    review_date DATE,
    reviewer_id INT,
    job_id INT,
    self_rating DECIMAL(5,2),
    rating DECIMAL(5,2),
    rating_label VARCHAR(100)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/performance_reviews.csv'
INTO TABLE performance_reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


USE hr_workforce_analytics;

CREATE TABLE survey_responses (
    response_id INT PRIMARY KEY,
    wave VARCHAR(50),
    survey_date DATE,
    employee_id INT,
    department_id INT,
    manager_id INT,
    engagement DECIMAL(5,2),
    manager_support DECIMAL(5,2),
    pay_fairness DECIMAL(5,2),
    workload_manageable DECIMAL(5,2),
    growth_opportunity DECIMAL(5,2),
    intent_to_stay DECIMAL(5,2),
    enps_score INT
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/survey_responses.csv'
INTO TABLE survey_responses
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

USE hr_workforce_analytics;

SELECT 'employees' AS table_name, COUNT(*) AS total_records FROM employees
UNION ALL
SELECT 'departments', COUNT(*) FROM departments
UNION ALL
SELECT 'jobs', COUNT(*) FROM jobs
UNION ALL
SELECT 'locations', COUNT(*) FROM locations
UNION ALL
SELECT 'employment_history', COUNT(*) FROM employment_history
UNION ALL
SELECT 'compensation_changes', COUNT(*) FROM compensation_changes
UNION ALL
SELECT 'performance_reviews', COUNT(*) FROM performance_reviews
UNION ALL
SELECT 'pay_bands', COUNT(*) FROM pay_bands
UNION ALL
SELECT 'survey_responses', COUNT(*) FROM survey_responses;

SELECT * FROM employees LIMIT 5;
SELECT * FROM departments LIMIT 5;
SELECT * FROM jobs LIMIT 5;
SELECT * FROM locations LIMIT 5;
SELECT * FROM employment_history LIMIT 5;
SELECT * FROM compensation_changes LIMIT 5;
SELECT * FROM performance_reviews LIMIT 5;
SELECT * FROM pay_bands LIMIT 5;
SELECT * FROM survey_responses LIMIT 5;

SELECT
    employee_id,
    COUNT(*) AS Total_Duplicate
FROM employees
GROUP BY employee_id
HAVING Total_Duplicate > 1;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN employee_id IS NULL THEN 1 ELSE 0 END) AS employee_id_Null,
    SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS first_name_Null,
    SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS last_name_Null,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_Null,
    SUM(CASE WHEN birth_date IS NULL THEN 1 ELSE 0 END) AS birth_date_Null,
    SUM(CASE WHEN work_email IS NULL THEN 1 ELSE 0 END) AS work_email_Null,
    SUM(CASE WHEN hire_date IS NULL THEN 1 ELSE 0 END) AS hire_date_Null,
    SUM(CASE WHEN employment_type IS NULL THEN 1 ELSE 0 END) AS employment_type_Null,
    SUM(CASE WHEN job_id IS NULL THEN 1 ELSE 0 END) AS job_id_Null,
    SUM(CASE WHEN department_id IS NULL THEN 1 ELSE 0 END) AS department_id_Null,
    SUM(CASE WHEN location_id IS NULL THEN 1 ELSE 0 END) AS location_id_Null,
    SUM(CASE WHEN work_state IS NULL THEN 1 ELSE 0 END) AS work_state_Null,
    SUM(CASE WHEN manager_id IS NULL THEN 1 ELSE 0 END) AS manager_id_Null,
    SUM(CASE WHEN commute_km IS NULL THEN 1 ELSE 0 END) AS commute_km_Null,
    SUM(CASE WHEN pay_basis IS NULL THEN 1 ELSE 0 END) AS pay_basis_Null,
    SUM(CASE WHEN current_pay IS NULL THEN 1 ELSE 0 END) AS current_pay_Null,
    SUM(CASE WHEN k401_deferral_pct IS NULL THEN 1 ELSE 0 END) AS k401_deferral_pct_Null,
    SUM(CASE WHEN medical_plan IS NULL THEN 1 ELSE 0 END) AS medical_plan_Null,
    SUM(CASE WHEN status IS NULL THEN 1 ELSE 0 END) AS status_Null,
    SUM(CASE WHEN termination_date IS NULL THEN 1 ELSE 0 END) AS termination_date_Null,
    SUM(CASE WHEN termination_type IS NULL THEN 1 ELSE 0 END) AS termination_type_Null,
    SUM(CASE WHEN termination_reason IS NULL THEN 1 ELSE 0 END) AS termination_reason_Null
FROM employees;

SELECT
    employee_id,
    termination_date,
    termination_type,
    termination_reason
    FROM employees
WHERE termination_date IS NULL
AND (
    termination_type IS NOT NULL
    OR termination_reason IS NOT NULL
);


SELECT
    SUM(CASE WHEN first_name = '' THEN 1 ELSE 0 END) AS first_name_Empty,
    SUM(CASE WHEN last_name = '' THEN 1 ELSE 0 END) AS last_name_Empty,
    SUM(CASE WHEN gender = '' THEN 1 ELSE 0 END) AS gender_Empty,
    SUM(CASE WHEN work_email = '' THEN 1 ELSE 0 END) AS work_email_Empty,
    SUM(CASE WHEN employment_type = '' THEN 1 ELSE 0 END) AS employment_type_Empty,
    SUM(CASE WHEN work_state = '' THEN 1 ELSE 0 END) AS work_state_Empty,
    SUM(CASE WHEN pay_basis = '' THEN 1 ELSE 0 END) AS pay_basis_Empty,
    SUM(CASE WHEN medical_plan = '' THEN 1 ELSE 0 END) AS medical_plan_Empty,
    SUM(CASE WHEN status = '' THEN 1 ELSE 0 END) AS status_Empty,
    SUM(CASE WHEN termination_type = '' THEN 1 ELSE 0 END) AS termination_type_Empty,
    SUM(CASE WHEN termination_reason = '' THEN 1 ELSE 0 END) AS termination_reason_Empty
FROM employees;

SELECT
    employee_id,
    status,
    termination_date,
    termination_type,
    termination_reason
FROM employees
WHERE termination_type = ''
   OR termination_reason = '';

SELECT
    COUNT(*) AS Total_Rows,
    SUM(termination_type IS NULL) AS Type_Null,
    SUM(termination_type = '') AS Type_Empty,
    SUM(termination_reason IS NULL) AS Reason_Null,
    SUM(termination_reason = '') AS Reason_Empty
FROM employees;

SELECT
    status,
    COUNT(*) AS Total_Employees
FROM employees
WHERE termination_type = ''
AND termination_reason = ''
GROUP BY status;

SELECT
    status,
    COUNT(*) AS Total_emp
FROM employees
WHERE status = 'Terminated'
AND (
    termination_date IS NULL
    OR termination_type = ''
    OR termination_reason = ''
)
GROUP BY status;

SELECT
    employee_id,
    COUNT(*) AS Total_Duplicate
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

SELECT
    employee_id,
    first_name,
    last_name,
    gender,
    birth_date,
    work_email,
    hire_date,
    employment_type,
    job_id,
    department_id,
    location_id,
    work_state,
    manager_id,
    commute_km,
    pay_basis,
    current_pay,
    k401_deferral_pct,
    medical_plan,
    status,
    termination_date,
    termination_type,
    termination_reason,
    COUNT(*) AS Total_Duplicate
FROM employees
GROUP BY
    employee_id,
    first_name,
    last_name,
    gender,
    birth_date,
    work_email,
    hire_date,
    employment_type,
    job_id,
    department_id,
    location_id,
    work_state,
    manager_id,
    commute_km,
    pay_basis,
    current_pay,
    k401_deferral_pct,
    medical_plan,
    status,
    termination_date,
    termination_type,
    termination_reason
HAVING COUNT(*) > 1;

SELECT
    status,
    COUNT(*) AS Empty_Medical_Plan
FROM employees
WHERE medical_plan = ''
GROUP BY status;

SELECT
    employment_type,
    COUNT(*) AS Total_Emp_Type
FROM employees
WHERE medical_plan = ''
GROUP BY employment_type;

CREATE TABLE employees_backup AS
SELECT * FROM employees;

UPDATE employees
SET medical_plan = NULL
WHERE medical_plan = ''
AND employee_id > 0;

SELECT
    COUNT(*) AS Medical_Plan_Null
FROM employees
WHERE medical_plan IS NULL;

SELECT
    status,
    medical_plan,
    COUNT(employee_id) AS Total_emp
FROM employees
GROUP BY status, medical_plan 
ORDER BY Total_emp DESC ;

SELECT
    medical_plan,
    status,
    COUNT(employee_id) AS Total_Emp
FROM employees
WHERE status = 'active'
GROUP BY medical_plan, status;

SELECT
    medical_plan,
    status,
    COUNT(employee_id) AS Total_Emp
FROM employees
WHERE status = 'terminated'
GROUP BY medical_plan, status;

SELECT
    gender,
    COUNT(employee_id) AS Total_Employees
FROM employees
GROUP BY gender;

SELECT
    gender,
    COUNT(employee_id) AS Total_Employees
FROM employees
GROUP BY gender
HAVING gender IS NULL;

SELECT
    COUNT(employee_id) AS Null_Gender_Count
FROM employees
WHERE gender IS NULL;

SELECT
    COUNT(*) AS Empty_Gender_Count
FROM employees
WHERE gender = '';

ALTER TABLE employees
ADD COLUMN emp_name VARCHAR(250);

UPDATE employees
SET emp_name = CONCAT_WS(' ', first_name, last_name)
WHERE employee_id > 0;

SELECT
    employee_id,
    first_name,
    last_name,
    emp_name
FROM employees
LIMIT 10;

ALTER TABLE employees
DROP COLUMN first_name,
DROP COLUMN last_name;

DESCRIBE employees;

ALTER TABLE employees
DROP COLUMN work_email;
SELECT
    COUNT(*) AS Total_Null
FROM employees
WHERE birth_date IS NULL;

SELECT
    COUNT(*) AS Total_Null
FROM employees
WHERE hire_date IS NULL;

SELECT
    MIN(birth_date) AS Oldest_Birth_Date,
    MAX(birth_date) AS Recent_Birth_Date,
    MIN(hire_date) AS First_Hire_Date,
    MAX(hire_date) AS Latest_Hire_Date
FROM employees;

With emp_Age AS ( SELECT
    employee_id,
    birth_date,
    TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS Age
FROM employees )
SELECT 
     employee_id,
    birth_date , Age
    FROM emp_Age
    WHERE Age <18 
;

With emp_Age_ AS ( SELECT
    employee_id,
    birth_date,
    TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS Age
FROM employees )
SELECT MIN(Age), MAX(Age) FROM emp_Age_ ;

SELECT
    employee_id,
    birth_date,
    hire_date
FROM employees
WHERE hire_date < birth_date;

SELECT
    COUNT(*) AS Total_Null
FROM employees
WHERE k401_deferral_pct IS NULL;

SELECT
    employee_id,
    birth_date,
    hire_date
FROM employees
WHERE hire_date < birth_date;

SELECT
    MAX(current_pay) AS Maximum_Salary,
    MIN(current_pay) AS Minimum_Salary
FROM employees;

SELECT
    employee_id,
    current_pay
FROM employees
WHERE current_pay IS NULL
   OR current_pay = 0;
   
SELECT
    employee_id,
    current_pay
FROM employees
WHERE current_pay < 0;

SELECT
    employee_id,
    emp_name,
    employment_type,
    pay_basis,
    current_pay,
    status
FROM employees
WHERE current_pay = 16;

SELECT
    MAX(k401_deferral_pct) AS Max_Contribution,
    MIN(k401_deferral_pct) AS Min_Contribution
FROM employees;

SELECT
    employee_id,
    k401_deferral_pct
FROM employees
WHERE k401_deferral_pct IS NULL;

SELECT
    employee_id,
    k401_deferral_pct
FROM employees
WHERE k401_deferral_pct < 0
   OR k401_deferral_pct > 100;
   
   SELECT
    MIN(commute_km) AS Min_Commute_KM,
    MAX(commute_km) AS Max_Commute_KM
FROM employees;
   
   SELECT
    COUNT(*) AS Null_Value
FROM employees
WHERE commute_km IS NULL;

SELECT
    status,
    COUNT(*) AS Total_Employees
FROM employees
GROUP BY status
ORDER BY status;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(status IS NULL) AS Null_Status,
    SUM(status = '') AS Empty_Status
FROM employees;

SELECT
    status,
    COUNT(*) AS Total_Employees
FROM employees
GROUP BY status
ORDER BY status;

SELECT
    employee_id,
    status,
    termination_date
FROM employees
WHERE status = 'active'
AND termination_date IS NOT NULL;

SELECT
    employee_id,
    status,
    termination_date
FROM employees
WHERE status = 'terminated'
AND termination_date IS NULL;

SELECT
    employee_id,
    termination_type,
    termination_reason
FROM employees
WHERE status = 'terminated'
AND (
    termination_type IS NULL
    OR termination_type = ''
    OR termination_reason IS NULL
    OR termination_reason = ''
);

SELECT
    e.employee_id,
    e.job_id
FROM employees AS e
LEFT JOIN jobs AS j
    ON e.job_id = j.job_id
WHERE j.job_id IS NULL;

SELECT
    e.employee_id,
    e.department_id,
    d.department_id
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

SELECT
    e.employee_id,
    e.location_id,
    d.location_id
FROM employees AS e
LEFT JOIN locations AS d
    ON e.location_id = d.location_id
WHERE d.location_id IS NULL;

SELECT
    e.employee_id,
    e.manager_id
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id
WHERE m.employee_id IS NULL
AND e.manager_id IS NOT NULL;

SELECT
    gender,
    COUNT(*) AS Total_Emp
FROM employees
GROUP BY gender
ORDER BY Total_Emp DESC;

SELECT
    employment_type,
    COUNT(*) AS Total_emp
FROM employees
GROUP BY employment_type;

SELECT
    pay_basis,
    COUNT(*) AS Total_emp
FROM employees
GROUP BY pay_basis;

SELECT
    work_state,
    COUNT(*) AS Total_emp
FROM employees
GROUP BY work_state;

SELECT
    employee_id,
    emp_name,
    job_id
FROM employees
WHERE manager_id IS NULL;

SELECT job_title
FROM jobs
WHERE job_id = 1;


SELECT
    SUM(emp_name = '') AS Empty_Name,
    SUM(gender = '') AS Empty_Gender,
    SUM(employment_type = '') AS Empty_Employment_Type,
    SUM(work_state = '') AS Empty_Work_State,
    SUM(pay_basis = '') AS Empty_Pay_Basis,
    SUM(status = '') AS Empty_Status,
    SUM(termination_type = '') AS Empty_Termination_Type,
    SUM(termination_reason = '') AS Empty_Termination_Reason
FROM employees;

DESCRIBE employees;

SELECT *
FROM departments;

SELECT COUNT(*) FROM departments ;
SELECT
    COUNT(*) AS Total_Records,

    COUNT(DISTINCT department_id) AS Unique_Department_IDs,

    SUM(department_id IS NULL) AS Null_Department_ID,
    SUM(department_name IS NULL) AS Null_Department_Name,
    SUM(band_family IS NULL) AS Null_Band_Family,

    SUM(department_name = '') AS Empty_Department_Name,
    SUM(band_family = '') AS Empty_Band_Family,

    COUNT(DISTINCT department_name) AS Unique_Department_Names,
    COUNT(DISTINCT band_family) AS Unique_Band_Families

FROM departments;

SELECT
    department_id,
    COUNT(*) AS Duplicate_Count
FROM departments
GROUP BY department_id
HAVING COUNT(*) > 1;

SELECT
    band_family,
    COUNT(*) AS Total_Departments
FROM departments
GROUP BY band_family;

SELECT *
FROM jobs;

SELECT
    COUNT(*) AS Total_Records,

    COUNT(DISTINCT job_id) AS Unique_Job_IDs,

    SUM(job_id IS NULL) AS Null_Job_ID,
    SUM(job_title IS NULL) AS Null_Job_Title,
    SUM(department_id IS NULL) AS Null_Department_ID,
    SUM(grade IS NULL) AS Null_Grade,
    SUM(band_family IS NULL) AS Null_Band_Family,
    SUM(pay_type IS NULL) AS Null_Pay_Type,
    SUM(exempt IS NULL) AS Null_Exempt,
    SUM(track IS NULL) AS Null_Track,
    SUM(level IS NULL) AS Null_Level,

    SUM(job_title = '') AS Empty_Job_Title,
    SUM(grade = '') AS Empty_Grade,
    SUM(band_family = '') AS Empty_Band_Family,
    SUM(pay_type = '') AS Empty_Pay_Type,
    SUM(track = '') AS Empty_Track,

    COUNT(DISTINCT job_title) AS Unique_Job_Titles,
    COUNT(DISTINCT department_id) AS Unique_Departments,
    COUNT(DISTINCT grade) AS Unique_Grades,
    COUNT(DISTINCT pay_type) AS Unique_Pay_Types,
    COUNT(DISTINCT track) AS Unique_Tracks

FROM jobs;

SELECT
    job_id,
    COUNT(*) AS Duplicate_Count
FROM jobs
GROUP BY job_id
HAVING COUNT(*) > 1;

SELECT
    pay_type,
    COUNT(*) AS Total_Jobs
FROM jobs
GROUP BY pay_type;
SELECT band_family, COUNT(*) AS Total_EMP
FROM jobs
GROUP BY band_family;

SELECT COUNT(*) AS Total_Jobs, exempt
FROM jobs
GROUP BY exempt;

SELECT COUNT(*) AS Total_Jobs, track
FROM jobs
GROUP BY track;

SELECT COUNT(*) AS Total_Jobs, grade
FROM jobs
GROUP BY grade;

SELECT COUNT(*) AS Total_Jobs, level
FROM jobs
GROUP BY level;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT job_id) AS Unique_Job_IDs,

    SUM(job_id IS NULL) AS Null_Job_ID,
    SUM(job_title IS NULL) AS Null_Job_Title,
    SUM(department_id IS NULL) AS Null_Department_ID,
    SUM(grade IS NULL) AS Null_Grade,
    SUM(band_family IS NULL) AS Null_Band_Family,
    SUM(pay_type IS NULL) AS Null_Pay_Type,
    SUM(exempt IS NULL) AS Null_Exempt,
    SUM(track IS NULL) AS Null_Track,
    SUM(level IS NULL) AS Null_Level,

    SUM(job_title = '') AS Empty_Job_Title,
    SUM(grade = '') AS Empty_Grade,
    SUM(band_family = '') AS Empty_Band_Family,
    SUM(pay_type = '') AS Empty_Pay_Type,
    SUM(track = '') AS Empty_Track,

    COUNT(DISTINCT job_title) AS Unique_Job_Titles,
    COUNT(DISTINCT department_id) AS Unique_Departments,
    COUNT(DISTINCT grade) AS Unique_Grades,
    COUNT(DISTINCT pay_type) AS Unique_Pay_Types,
    COUNT(DISTINCT track) AS Unique_Tracks

FROM jobs;

DESCRIBE compensation_changes;

SELECT
    COUNT(*) AS Total_Records,

    SUM(change_id IS NULL) AS Null_Change_ID,
    SUM(employee_id IS NULL) AS Null_Employee_ID,
    SUM(effective_date IS NULL) AS Null_Effective_Date,
    SUM(reason IS NULL) AS Null_Reason,
    SUM(job_id IS NULL) AS Null_Job_ID,
    SUM(pay_basis IS NULL) AS Null_Pay_Basis,
    SUM(previous_pay IS NULL) AS Null_Previous_Pay,
    SUM(new_pay IS NULL) AS Null_New_Pay

FROM compensation_changes;

SELECT
    change_id,
    COUNT(*) AS Duplicate_Count
FROM compensation_changes
GROUP BY change_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS Total_Null,
    reason
FROM compensation_changes
WHERE previous_pay IS NULL
GROUP BY reason;

SELECT
    SUM(reason = '') AS Empty_Reason,
    SUM(pay_basis = '') AS Empty_Pay_Basis
FROM compensation_changes;

SELECT
    change_id, employee_id, effective_date, reason,
    job_id, pay_basis, previous_pay, new_pay,
    COUNT(*) AS Duplicate_Count
FROM compensation_changes
GROUP BY
    change_id, employee_id, effective_date, reason,
    job_id, pay_basis, previous_pay, new_pay
HAVING COUNT(*) > 1;

SELECT
    reason,
    COUNT(*) AS Total_Changes
FROM compensation_changes
GROUP BY reason
ORDER BY Total_Changes DESC;

SELECT
    pay_basis,
    COUNT(*) AS Total_Records
FROM compensation_changes
GROUP BY pay_basis;

SELECT
    MIN(previous_pay) AS Min_Previous_Pay,
    MAX(previous_pay) AS Max_Previous_Pay,
    MIN(new_pay) AS Min_New_Pay,
    MAX(new_pay) AS Max_New_Pay
FROM compensation_changes;

SELECT
    SUM(previous_pay < 0) AS Negative_Previous_Pay,
    SUM(new_pay < 0) AS Negative_New_Pay,
    SUM(previous_pay = 0) AS Zero_Previous_Pay,
    SUM(new_pay = 0) AS Zero_New_Pay
FROM compensation_changes;

SELECT
    SUM(new_pay > previous_pay) AS Pay_Increase,
    SUM(new_pay < previous_pay) AS Pay_Decrease,
    SUM(new_pay = previous_pay) AS No_Pay_Change
FROM compensation_changes
WHERE previous_pay IS NOT NULL;

SELECT
    MIN(effective_date) AS First_Change_Date,
    MAX(effective_date) AS Last_Change_Date,
    SUM(effective_date > CURDATE()) AS Future_Dates
FROM compensation_changes;

SELECT
    COUNT(DISTINCT employee_id) AS Unique_Employees,
    COUNT(DISTINCT job_id) AS Unique_Jobs
FROM compensation_changes;

SELECT COUNT(*) AS Unmatched_Employees
FROM compensation_changes c
LEFT JOIN employees e
    ON c.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

SELECT COUNT(*) AS Unmatched_Jobs
FROM compensation_changes c
LEFT JOIN jobs j
    ON c.job_id = j.job_id
WHERE j.job_id IS NULL;

DESCRIBE locations;

SELECT
    COUNT(*) AS Total_Records,
    SUM(location_id IS NULL) AS Null_Location_ID,
    SUM(location_name IS NULL) AS Null_Location_Name,
    SUM(city IS NULL) AS Null_City,
    SUM(state IS NULL) AS Null_State,
    SUM(location_type IS NULL) AS Null_Location_Type
FROM locations;

SELECT
    location_id,
    COUNT(*) AS Duplicate_Count
FROM locations
GROUP BY location_id
HAVING COUNT(*) > 1;

SELECT
    SUM(location_name = '') AS Empty_Location_Name,
    SUM(city = '') AS Empty_City,
    SUM(state = '') AS Empty_State,
    SUM(location_type = '') AS Empty_Location_Type
FROM locations;

SELECT *
FROM locations
WHERE city = ''
   OR state = '';
   
UPDATE locations
SET
    city = NULL,
    state = NULL
WHERE location_id = 6;

SELECT *
FROM locations
WHERE location_id = 6;

SELECT
    location_id,
    city,
    state,
    city IS NULL AS City_Is_Null,
    state IS NULL AS State_Is_Null,
    city = '' AS City_Is_Empty,
    state = '' AS State_Is_Empty
FROM locations
WHERE location_id = 6;

SELECT
    location_type,
    COUNT(*) AS Total_Locations
FROM locations
GROUP BY location_type;

SELECT
    location_type,
    COUNT(*) AS Total_Locations
FROM locations
GROUP BY location_type;

SELECT
    city,
    COUNT(*) AS Total_Locations
FROM locations
GROUP BY city;

SELECT
    state,
    COUNT(*) AS Total_Locations
FROM locations
GROUP BY state;

SELECT COUNT(*) AS Unmatched_Locations
FROM employees e
LEFT JOIN locations l
    ON e.location_id = l.location_id
WHERE l.location_id IS NULL;

DESCRIBE employment_history;

SELECT
    COUNT(*) AS Total_Records,
    SUM(event_id IS NULL) AS Null_Event_ID,
    SUM(employee_id IS NULL) AS Null_Employee_ID,
    SUM(event_date IS NULL) AS Null_Event_Date,
    SUM(event_type IS NULL) AS Null_Event_Type,
    SUM(reason IS NULL) AS Null_Reason,
    SUM(from_job_id IS NULL) AS Null_From_Job_ID,
    SUM(to_job_id IS NULL) AS Null_To_Job_ID,
    SUM(from_location_id IS NULL) AS Null_From_Location_ID,
    SUM(to_location_id IS NULL) AS Null_To_Location_ID,
    SUM(from_manager_id IS NULL) AS Null_From_Manager_ID,
    SUM(to_manager_id IS NULL) AS Null_To_Manager_ID
FROM employment_history;

SELECT
    event_id,
    COUNT(*) AS Duplicate_Count
FROM employment_history
GROUP BY event_id
HAVING COUNT(*) > 1;

SELECT
    employee_id,
    event_date,
    event_type,
    reason,
    from_job_id,
    to_job_id,
    from_location_id,
    to_location_id,
    from_manager_id,
    to_manager_id,
    COUNT(*) AS Duplicate_Count
FROM employment_history
GROUP BY
    employee_id,
    event_date,
    event_type,
    reason,
    from_job_id,
    to_job_id,
    from_location_id,
    to_location_id,
    from_manager_id,
    to_manager_id
HAVING COUNT(*) > 1;

SELECT
    SUM(TRIM(event_type) = '') AS Empty_Event_Type,
    SUM(TRIM(reason) = '') AS Empty_Reason
FROM employment_history;

SELECT
    SUM(TRIM(event_type) = '') AS Empty_Event_Type,
    SUM(TRIM(reason) = '') AS Empty_Reason
FROM employment_history;

SELECT
    event_type,
    COUNT(*) AS Total_Events
FROM employment_history
GROUP BY event_type
ORDER BY Total_Events DESC;

SELECT
    event_type,
    reason,
    COUNT(*) AS Total_Events
FROM employment_history
GROUP BY event_type, reason
ORDER BY event_type, Total_Events DESC;

SELECT
    MIN(event_date) AS First_Event_Date,
    MAX(event_date) AS Last_Event_Date,
    SUM(event_date > CURDATE()) AS Future_Event_Dates,
    SUM(event_date IS NULL) AS Null_Event_Dates
FROM employment_history;

SELECT
    event_type,
    COUNT(*) AS Total_Events,
    SUM(from_job_id IS NULL) AS Null_From_Job,
    SUM(to_job_id IS NULL) AS Null_To_Job,
    SUM(from_location_id IS NULL) AS Null_From_Location,
    SUM(to_location_id IS NULL) AS Null_To_Location,
    SUM(from_manager_id IS NULL) AS Null_From_Manager,
    SUM(to_manager_id IS NULL) AS Null_To_Manager
FROM employment_history
GROUP BY event_type
ORDER BY event_type;

SELECT
    event_id,
    employee_id,
    event_date,
    event_type,
    reason,
    to_job_id,
    to_location_id,
    to_manager_id
FROM employment_history
WHERE event_type = 'hire'
AND to_manager_id IS NULL
LIMIT 20;

SELECT
    eh.employee_id,
    e.emp_name,
    eh.to_manager_id AS History_Manager_ID,
    e.manager_id AS Current_Manager_ID
FROM employment_history eh
JOIN employees e
    ON eh.employee_id = e.employee_id
WHERE eh.event_type = 'hire'
AND eh.to_manager_id IS NULL
LIMIT 20;

SELECT
    eh.employee_id,
    e.emp_name,
    eh.from_manager_id AS Previous_Manager_ID,
    eh.to_manager_id AS New_Manager_ID,
    e.manager_id AS Current_Manager_ID
FROM employment_history eh
JOIN employees e
    ON eh.employee_id = e.employee_id
WHERE eh.event_type = 'manager change'
AND eh.from_manager_id IS NULL
LIMIT 20;

SELECT
    eh.employee_id
FROM employment_history AS eh
LEFT JOIN employees AS e
    ON eh.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

SELECT
    COUNT(CASE
        WHEN eh.from_job_id IS NOT NULL
        AND j1.job_id IS NULL THEN 1
    END) AS Unmatched_From_Job,

    COUNT(CASE
        WHEN eh.to_job_id IS NOT NULL
        AND j2.job_id IS NULL THEN 1
    END) AS Unmatched_To_Job

FROM employment_history AS eh
LEFT JOIN jobs AS j1
    ON eh.from_job_id = j1.job_id
LEFT JOIN jobs AS j2
    ON eh.to_job_id = j2.job_id;
    
SELECT
    COUNT(CASE
        WHEN eh.from_location_id IS NOT NULL
        AND l1.location_id IS NULL THEN 1
    END) AS Unmatched_From_Location,

    COUNT(CASE
        WHEN eh.to_location_id IS NOT NULL
        AND l2.location_id IS NULL THEN 1
    END) AS Unmatched_To_Location

FROM employment_history AS eh
LEFT JOIN locations AS l1
    ON eh.from_location_id = l1.location_id
LEFT JOIN locations AS l2
    ON eh.to_location_id = l2.location_id;
    
SELECT
    COUNT(CASE
        WHEN eh.from_manager_id IS NOT NULL
        AND e1.employee_id IS NULL THEN 1
    END) AS Unmatched_From_Manager,

    COUNT(CASE
        WHEN eh.to_manager_id IS NOT NULL
        AND e2.employee_id IS NULL THEN 1
    END) AS Unmatched_To_Manager

FROM employment_history AS eh
LEFT JOIN employees AS e1
    ON eh.from_manager_id = e1.employee_id
LEFT JOIN employees AS e2
    ON eh.to_manager_id = e2.employee_id;
    
DESCRIBE performance_reviews;

SELECT
    COUNT(*) AS Total_Records,
    SUM(review_id IS NULL) AS Null_review_id,
    SUM(employee_id IS NULL) AS Null_employee_id,
    SUM(review_year IS NULL) AS Null_review_year,
    SUM(review_date IS NULL) AS Null_review_date,
    SUM(reviewer_id IS NULL) AS Null_reviewer_id,
    SUM(job_id IS NULL) AS Null_job_id,
    SUM(self_rating IS NULL) AS Null_self_rating,
    SUM(rating IS NULL) AS Null_rating,
    SUM(rating_label IS NULL) AS Null_rating_label
FROM performance_reviews;

SELECT
    review_id,
    COUNT(*) AS Duplicate_Count
FROM performance_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

SELECT
    employee_id,
    review_year,
    review_date,
    reviewer_id,
    job_id,
    self_rating,
    rating,
    rating_label,
    COUNT(*) AS Duplicate_Count
FROM performance_reviews
GROUP BY
    employee_id,
    review_year,
    review_date,
    reviewer_id,
    job_id,
    self_rating,
    rating,
    rating_label
HAVING COUNT(*) > 1;

SELECT
    SUM(TRIM(rating_label) = '') AS Empty_Rating_Label
FROM performance_reviews;

SELECT
    rating_label,
    COUNT(*) AS Total_Reviews
FROM performance_reviews
GROUP BY rating_label
ORDER BY Total_Reviews DESC;

SELECT 
    MIN(rating) AS Minimum_Rating, 
	MAX(rating) AS Maximum_Rating,
    MIN(self_rating) AS Minimun_SelfRating,
    MAX(self_rating) AS Maximum_SelfRating 
FROM performance_reviews ;

SELECT
    SUM(rating < 1 OR rating > 5) AS Invalid_Rating,
    SUM(self_rating < 1 OR self_rating > 5) AS Invalid_Self_Rating
FROM performance_reviews;

SELECT
    MIN(review_year) AS First_Review_Year,
    MAX(review_year) AS Last_Review_Year,
    SUM(review_year > YEAR(CURDATE())) AS Future_Review_Years
FROM performance_reviews;

SELECT
    COUNT(*) AS Total_Records,
    SUM(YEAR(review_date) <> review_year) AS Year_Mismatch
FROM performance_reviews;

SELECT
    COUNT(*) AS Unmatched_Employee_IDs
FROM performance_reviews AS pr
LEFT JOIN employees AS e
    ON pr.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

SELECT
    COUNT(*) AS Unmatched_Job_IDs
FROM performance_reviews AS pr
LEFT JOIN jobs AS j
    ON pr.job_id = j.job_id
WHERE j.job_id IS NULL;

DESCRIBE pay_bands;

SELECT
    COUNT(*) AS Total_Records,
    SUM(pay_band_id IS NULL) AS Null_pay_band_id,
    SUM(grade IS NULL) AS Null_grade,
    SUM(band_family IS NULL) AS Null_band_family,
    SUM(year IS NULL) AS Null_year,
    SUM(pay_basis IS NULL) AS Null_pay_basis,
    SUM(band_min IS NULL) AS Null_band_min,
    SUM(band_midpoint IS NULL) AS Null_band_midpoint,
    SUM(band_max IS NULL) AS Null_band_max
FROM pay_bands;

SELECT
    pay_band_id,
    COUNT(*) AS Duplicate_Count
FROM pay_bands
GROUP BY pay_band_id
HAVING COUNT(*) > 1;

SELECT
    grade,
    band_family,
    year,
    pay_basis,
    band_min,
    band_midpoint,
    band_max,
    COUNT(*) AS Duplicate_Count
FROM pay_bands
GROUP BY
    grade,
    band_family,
    year,
    pay_basis,
    band_min,
    band_midpoint,
    band_max
HAVING COUNT(*) > 1;

SELECT
    SUM(TRIM(grade) = '') AS Empty_Grade,
    SUM(TRIM(band_family) = '') AS Empty_Band_Family,
    SUM(TRIM(pay_basis) = '') AS Empty_Pay_Basis
FROM pay_bands;

SELECT
    grade,
    band_family,
    pay_basis,
    COUNT(*) AS Total_Records
FROM pay_bands
GROUP BY
    grade,
    band_family,
    pay_basis
ORDER BY grade, band_family, pay_basis;

SELECT
    year,
    COUNT(*) AS Total_Records
FROM pay_bands
GROUP BY year
ORDER BY year;

SELECT
    SUM(CASE
        WHEN band_min >= band_midpoint THEN 1
        ELSE 0
    END) AS Invalid_Min_vs_Midpoint,

    SUM(CASE
        WHEN band_midpoint >= band_max THEN 1
        ELSE 0
    END) AS Invalid_Midpoint_vs_Max,

    SUM(CASE
        WHEN band_min < 0
          OR band_midpoint < 0
          OR band_max < 0 THEN 1
        ELSE 0
    END) AS Negative_Pay_Records

FROM pay_bands;

SELECT
    p.grade,
    p.band_family,
    COUNT(*) AS Total_Pay_Bands,
    COUNT(j.job_id) AS Matching_Jobs
FROM pay_bands AS p
LEFT JOIN jobs AS j
    ON p.grade = j.grade
    AND p.band_family = j.band_family
GROUP BY
    p.grade,
    p.band_family;
    
SELECT *
FROM pay_bands AS p
WHERE p.grade = 'G11'
  AND p.band_family = 'technology';
  
SELECT *
FROM jobs AS j
WHERE j.grade = 'G11';

SELECT
    j.job_title,
    j.grade,
    j.band_family,
    j.department_id,
    d.department_name
FROM jobs AS j
LEFT JOIN departments AS d
    ON j.department_id = d.department_id
WHERE j.grade = 'G11';

DESCRIBE survey_responses;

SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE WHEN response_id IS NULL THEN 1 ELSE 0 END) AS Null_response_id,
    SUM(CASE WHEN wave IS NULL THEN 1 ELSE 0 END) AS Null_wave,
    SUM(CASE WHEN survey_date IS NULL THEN 1 ELSE 0 END) AS Null_survey_date,
    SUM(CASE WHEN employee_id IS NULL THEN 1 ELSE 0 END) AS Null_employee_id,
    SUM(CASE WHEN department_id IS NULL THEN 1 ELSE 0 END) AS Null_department_id,
    SUM(CASE WHEN manager_id IS NULL THEN 1 ELSE 0 END) AS Null_manager_id,
    SUM(CASE WHEN engagement IS NULL THEN 1 ELSE 0 END) AS Null_engagement,
    SUM(CASE WHEN manager_support IS NULL THEN 1 ELSE 0 END) AS Null_manager_support,
    SUM(CASE WHEN pay_fairness IS NULL THEN 1 ELSE 0 END) AS Null_pay_fairness,
    SUM(CASE WHEN workload_manageable IS NULL THEN 1 ELSE 0 END) AS Null_workload_manageable,
    SUM(CASE WHEN growth_opportunity IS NULL THEN 1 ELSE 0 END) AS Null_growth_opportunity,
    SUM(CASE WHEN intent_to_stay IS NULL THEN 1 ELSE 0 END) AS Null_intent_to_stay,
    SUM(CASE WHEN enps_score IS NULL THEN 1 ELSE 0 END) AS Null_enps_score

FROM survey_responses;

SELECT
    response_id,
    COUNT(*) AS Duplicate_Count
FROM survey_responses
GROUP BY response_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS Total_Empty_Wave
FROM survey_responses
WHERE wave = '';

SELECT
    MIN(survey_date) AS Earliest_Survey_Date,
    MAX(survey_date) AS Latest_Survey_Date,
    SUM(CASE
        WHEN survey_date > CURDATE() THEN 1
        ELSE 0
    END) AS Future_Date_Count
FROM survey_responses;

SELECT
    wave,
    COUNT(*) AS Total_Responses
FROM survey_responses
GROUP BY wave
ORDER BY wave;

SELECT
    MIN(engagement) AS Min_Engagement,
    MAX(engagement) AS Max_Engagement,
    MIN(manager_support) AS Min_Manager_Support,
    MAX(manager_support) AS Max_Manager_Support,
    MIN(pay_fairness) AS Min_Pay_Fairness,
    MAX(pay_fairness) AS Max_Pay_Fairness,
    MIN(workload_manageable) AS Min_Workload,
    MAX(workload_manageable) AS Max_Workload,
    MIN(growth_opportunity) AS Min_Growth,
    MAX(growth_opportunity) AS Max_Growth,
    MIN(intent_to_stay) AS Min_Intent_To_Stay,
    MAX(intent_to_stay) AS Max_Intent_To_Stay
FROM survey_responses;

SELECT
    MIN(enps_score) AS Min_eNPS,
    MAX(enps_score) AS Max_eNPS,
    SUM(CASE
        WHEN enps_score < -100 OR enps_score > 100 THEN 1
        ELSE 0
    END) AS Invalid_eNPS_Count
FROM survey_responses;

SELECT
    COUNT(*) AS Unmatched_Employee_IDs
FROM survey_responses AS s
LEFT JOIN employees AS e
    ON s.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

SELECT
    COUNT(*) AS Unmatched_Department_IDs
FROM survey_responses AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id
WHERE d.department_id IS NULL;


SELECT
    COUNT(*) AS Unmatched_Manager_IDs
FROM survey_responses AS s
LEFT JOIN employees AS e
    ON s.manager_id = e.employee_id
WHERE s.manager_id IS NOT NULL
  AND e.employee_id IS NULL;
  
  SELECT
    ROUND(AVG(engagement), 2) AS Avg_Engagement,
    ROUND(AVG(manager_support), 2) AS Avg_Manager_Support,
    ROUND(AVG(pay_fairness), 2) AS Avg_Pay_Fairness,
    ROUND(AVG(workload_manageable), 2) AS Avg_Workload,
    ROUND(AVG(growth_opportunity), 2) AS Avg_Growth_Opportunity,
    ROUND(AVG(intent_to_stay), 2) AS Avg_Intent_To_Stay,
    ROUND(AVG(enps_score), 2) AS Avg_eNPS_Score
FROM survey_responses;

SELECT
    wave,
    COUNT(*) AS Total_Responses,
    ROUND(AVG(engagement), 2) AS Avg_Engagement,
    ROUND(AVG(manager_support), 2) AS Avg_Manager_Support,
    ROUND(AVG(pay_fairness), 2) AS Avg_Pay_Fairness,
    ROUND(AVG(workload_manageable), 2) AS Avg_Workload,
    ROUND(AVG(growth_opportunity), 2) AS Avg_Growth,
    ROUND(AVG(intent_to_stay), 2) AS Avg_Intent_To_Stay
FROM survey_responses
GROUP BY wave
ORDER BY wave;

SELECT
    d.department_name,
    COUNT(s.response_id) AS Total_Responses,
    ROUND(AVG(s.engagement), 2) AS Avg_Engagement,
    ROUND(AVG(s.manager_support), 2) AS Avg_Manager_Support,
    ROUND(AVG(s.pay_fairness), 2) AS Avg_Pay_Fairness,
    ROUND(AVG(s.intent_to_stay), 2) AS Avg_Intent_To_Stay
FROM survey_responses AS s
JOIN departments AS d
    ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY Avg_Engagement DESC;

SELECT
    s.manager_id,
    m.emp_name AS Manager_Name,
    COUNT(*) AS Total_Responses,
    ROUND(AVG(s.manager_support), 2) AS Avg_Manager_Support,
    ROUND(AVG(s.engagement), 2) AS Avg_Engagement,
    ROUND(AVG(s.intent_to_stay), 2) AS Avg_Intent_To_Stay
FROM survey_responses AS s
JOIN employees AS m
    ON s.manager_id = m.employee_id
GROUP BY s.manager_id, m.emp_name
HAVING COUNT(*) >= 10
ORDER BY Avg_Manager_Support ASC;

SELECT
    ROUND(
        (AVG(manager_support * engagement)
        - AVG(manager_support) * AVG(engagement))
        /
        (STDDEV_POP(manager_support) * STDDEV_POP(engagement)),
        3
    ) AS Manager_Support_Engagement_Correlation
FROM survey_responses;

SELECT
    ROUND(
        (AVG(engagement * intent_to_stay)
        - AVG(engagement) * AVG(intent_to_stay))
        /
        (STDDEV_POP(engagement) * STDDEV_POP(intent_to_stay)),
        3
    ) AS Engagement_Intent_To_Stay_Correlation
FROM survey_responses;

SELECT
    response_id,
    wave,
    survey_date,
    employee_id,
    department_id,
    manager_id,
    engagement,
    manager_support,
    pay_fairness,
    workload_manageable,
    growth_opportunity,
    intent_to_stay,
    enps_score,
    COUNT(*) AS Duplicate_Count
FROM survey_responses
GROUP BY
    response_id,
    wave,
    survey_date,
    employee_id,
    department_id,
    manager_id,
    engagement,
    manager_support,
    pay_fairness,
    workload_manageable,
    growth_opportunity,
    intent_to_stay,
    enps_score
HAVING COUNT(*) > 1;


-- Business Analysis 

-- Total Employees
SELECT 
    COUNT(employee_id) AS Total_Emplyees 
FROM employees;
-- Total Active Employees
SELECT 
    COUNT(employee_id) AS Total_Emplyees 
FROM employees 
WHERE status = "active" ;
-- Total Inactive Employees
SELECT 
    COUNT(employee_id) AS Total_Emplyees 
FROM employees 
WHERE status = "terminated" ;
-- Terminated Employee Percentage
WITH emp_data AS (
    SELECT
        COUNT(employee_id) AS Total_Employee,
        COUNT(CASE
            WHEN status = 'terminated' THEN 1
        END) AS Terminated_Employee
    FROM employees
)
SELECT
    Total_Employee,
    Terminated_Employee,
    ROUND(
        (Terminated_Employee / Total_Employee) * 100, 2
    ) AS Terminated_Percentage
FROM emp_data;

-- Total Employees By gender and %
SELECT
    gender,
    COUNT(employee_id) AS Total_Employees,
    ROUND(
        COUNT(employee_id) * 100.0 /
        (SELECT COUNT(*) FROM employees), 2
    ) AS Gender_Percentage
FROM employees
GROUP BY gender
ORDER BY Total_Employees DESC;

-- Employment Type Distribution (Full-time vs Seasonal) 
SELECT
    employment_type,
    COUNT(employee_id) AS Total_Employees,
    ROUND(
        COUNT(employee_id) * 100.0 /
        (SELECT COUNT(*) FROM employees), 2
    ) AS Employment_Type_Percentage
FROM employees
GROUP BY employment_type
ORDER BY Total_Employees DESC;

-- Department-wise Employee Distribution 
SELECT
    d.department_name,
    COUNT(e.employee_id) AS Total_Employee,
    ROUND(
    COUNT(e.employee_id) * 100 /
    (SELECT COUNT(*) FROM employees), 2
) AS Department_Wise_Percentage
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY Total_Employee DESC;

-- Job Designation Distribution

WITH job_data AS (
    SELECT
        j.job_title AS Job_Title,
        COUNT(e.employee_id) AS Total_Employees
    FROM employees AS e
    INNER JOIN jobs AS j
        ON e.job_id = j.job_id
    GROUP BY j.job_title
)
SELECT
    Job_Title,
    Total_Employees,
    ROUND(
        Total_Employees * 100.0 /
        SUM(Total_Employees) OVER (), 2
    ) AS Job_Percentage
FROM job_data
ORDER BY Total_Employees DESC;

-- Location-wise Workforce Analysis

WITH employee_location AS (
    SELECT
        l.location_name AS Location_Name,
        l.city AS City,
        l.state AS State,
        COUNT(e.employee_id) AS Total_Employees
    FROM locations AS l
    INNER JOIN employees AS e
        ON l.location_id = e.location_id
    GROUP BY
        l.location_name,
        l.city,
        l.state
)
SELECT
    Location_Name,
    City,
    State,
    Total_Employees,
    ROUND(
        Total_Employees * 100.0 /
        SUM(Total_Employees) OVER(), 2
    ) AS Location_Percentage
FROM employee_location
ORDER BY Total_Employees DESC;

-- Pay Basis Distribution
SELECT
    pay_basis AS Pay_Basis,
    COUNT(employee_id) AS Total_Employees,
    ROUND(
        COUNT(employee_id) * 100.0 /
        (SELECT COUNT(*) FROM employees), 2
    ) AS Employee_Percentage
FROM employees
GROUP BY pay_basis
ORDER BY Total_Employees DESC;

ALTER TABLE employees
ADD COLUMN Age_Group VARCHAR(20);

UPDATE employees
SET Age_Group =
    CASE
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) < 25
            THEN 'Under 25'
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) BETWEEN 25 AND 34
            THEN '25-34'
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) BETWEEN 35 AND 44
            THEN '35-44'
        WHEN TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) BETWEEN 45 AND 54
            THEN '45-54'
        ELSE '55+'
    END
WHERE employee_id > 0;

SELECT
    Age_Group,
    COUNT(employee_id) AS Total_Employees
FROM employees
GROUP BY Age_Group
ORDER BY MIN(TIMESTAMPDIFF(YEAR, birth_date, CURDATE()));

-- Age Group Distribution
SELECT
    Age_Group,
    COUNT(employee_id) AS Total_Employees,
    ROUND(
        COUNT(employee_id) * 100.0 /
        (SELECT COUNT(*) FROM employees), 2
    ) AS Employee_Percentage
FROM employees
GROUP BY Age_Group
ORDER BY MIN(TIMESTAMPDIFF(YEAR, birth_date, CURDATE())); 

-- Overall Attrition Analysis

-- Total Employee , Active Employee , Total Attrition , Attrition Rate 

SELECT 
    COUNT(employee_id) AS Total_Employee, 
	SUM(CASE WHEN status = "active" THEN 1 ELSE 0 END ) AS Active_Employee, 
	SUM(CASE WHEN status = "terminated" THEN 1 ELSE 0 END ) AS Terminated_Employee,
    Round( (SUM(CASE WHEN status = "terminated" THEN 1 ELSE 0 END ))* 100 / (COUNT(employee_id)),2) AS Overall_Terminated_Percentage
    FROM 
       employees;
       
-- Year-wise Attrition Analysis

SELECT
    YEAR(termination_date) AS Years,
    COUNT(employee_id) AS Total_Terminated_Employees
FROM employees
WHERE status = 'terminated'
GROUP BY YEAR(termination_date)
ORDER BY Years;

-- Year-wise Termination Percentage
SELECT
    YEAR(termination_date) AS Years,
    COUNT(employee_id) AS Total_Terminated_Employees,
    ROUND(
        COUNT(employee_id) * 100.0 /
        (SELECT COUNT(*)
         FROM employees
         WHERE status = 'terminated'),
        2
    ) AS Termination_Share_Percentage
FROM employees
WHERE status = 'terminated'
GROUP BY YEAR(termination_date)
ORDER BY Years;

-- Year-wise New Hires Analysis
SELECT
    YEAR(hire_date) AS Hire_Year,
    COUNT(employee_id) AS Total_hire_Employee
FROM employees
GROUP BY YEAR(hire_date)
ORDER BY YEAR(hire_date) ASC;


WITH years AS (
    SELECT 2023 AS year
    UNION ALL
    SELECT 2024
    UNION ALL
    SELECT 2025
),

headcount_analysis AS (
    SELECT
        y.year,

        -- Opening Headcount
        SUM(
            CASE
                WHEN e.hire_date < MAKEDATE(y.year, 1)
                AND (
                    e.termination_date IS NULL
                    OR e.termination_date >= MAKEDATE(y.year, 1)
                )
                THEN 1 ELSE 0
            END
        ) AS Opening_Headcount,

        -- New Hires
        SUM(
            CASE
                WHEN e.hire_date >= MAKEDATE(y.year, 1)
                AND e.hire_date < MAKEDATE(y.year + 1, 1)
                THEN 1 ELSE 0
            END
        ) AS New_Hires,

        -- Terminated Employees
        SUM(
            CASE
                WHEN e.termination_date >= MAKEDATE(y.year, 1)
                AND e.termination_date < MAKEDATE(y.year + 1, 1)
                THEN 1 ELSE 0
            END
        ) AS Terminated_Employees,

        -- Closing Headcount
        SUM(
            CASE
                WHEN e.hire_date < MAKEDATE(y.year + 1, 1)
                AND (
                    e.termination_date IS NULL
                    OR e.termination_date >= MAKEDATE(y.year + 1, 1)
                )
                THEN 1 ELSE 0
            END
        ) AS Closing_Headcount

    FROM years y
    CROSS JOIN employees e
    GROUP BY y.year
)

SELECT
    year,
    Opening_Headcount,
    New_Hires,
    Terminated_Employees,
    Closing_Headcount,

    ROUND(
        (Opening_Headcount + Closing_Headcount) / 2,
        2
    ) AS Average_Headcount,

    ROUND(
        Terminated_Employees * 100.0 /
        NULLIF(
            (Opening_Headcount + Closing_Headcount) / 2,
            0
        ),
        2
    ) AS Annual_Termination_Rate

FROM headcount_analysis
ORDER BY year;


-- Department-wise Attrition
SELECT
    d.department_name AS Department,

    COUNT(e.employee_id) AS Total_Terminated_Employees,

    ROUND(
        COUNT(e.employee_id) * 100.0 /
        (
            SELECT COUNT(*)
            FROM employees
            WHERE status = 'terminated'
        ),
        2
    ) AS Termination_Share_Percentage

FROM employees AS e

INNER JOIN departments AS d
    ON d.department_id = e.department_id

WHERE e.status = 'terminated'

GROUP BY d.department_name

ORDER BY Total_Terminated_Employees DESC;

SELECT
    d.department_name AS Department,

    COUNT(e.employee_id) AS Total_Employees,

    SUM(CASE
        WHEN e.status = 'active' THEN 1
        ELSE 0
    END) AS Active_Employees,

    SUM(CASE
        WHEN e.status = 'terminated' THEN 1
        ELSE 0
    END) AS Terminated_Employees,

    ROUND(
        SUM(CASE
            WHEN e.status = 'terminated' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(e.employee_id),
        2
    ) AS Termination_Rate_Percentage

FROM employees AS e

INNER JOIN departments AS d
    ON e.department_id = d.department_id

GROUP BY d.department_name

ORDER BY Termination_Rate_Percentage DESC;

-- Job-wise Employee Attrition
SELECT
    j.job_title AS Job_Title,

    COUNT(e.employee_id) AS Total_Employees_By_Job,

    SUM(
        CASE
            WHEN e.status = 'active' THEN 1
            ELSE 0
        END
    ) AS Active_Employees,

    SUM(
        CASE
            WHEN e.status = 'terminated' THEN 1
            ELSE 0
        END
    ) AS Terminated_Employees,

    ROUND(
        SUM(
            CASE
                WHEN e.status = 'terminated' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(e.employee_id),
        2
    ) AS Termination_Rate

FROM employees AS e

INNER JOIN jobs AS j
    ON j.job_id = e.job_id

GROUP BY j.job_title

ORDER BY Termination_Rate DESC;

-- Location-wise Employee Attrition

SELECT
    l.location_name AS Location_Name,
    l.state AS State,

    COUNT(e.employee_id) AS Total_Employees,

    SUM(
        CASE
            WHEN e.status = 'active' THEN 1
            ELSE 0
        END
    ) AS Active_Employees,

    SUM(
        CASE
            WHEN e.status = 'terminated' THEN 1
            ELSE 0
        END
    ) AS Terminated_Employees,

    ROUND(
        SUM(
            CASE
                WHEN e.status = 'terminated' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(e.employee_id),
        2
    ) AS Termination_Rate

FROM employees AS e

INNER JOIN locations AS l
    ON e.location_id = l.location_id

GROUP BY
    l.location_name,
    l.state

ORDER BY Termination_Rate DESC;

-- Age Group-wise Attrition

SELECT
    Age_Group,
    COUNT(employee_id) AS Total_Employee,
    SUM(CASE WHEN status = 'active' THEN 1 ELSE 0 END) AS Active_Employee,
    SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END) AS Terminated_Employee,
    ROUND(
        SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(employee_id),
        2
    ) AS Termination_Rate_Percentage
FROM employees
GROUP BY Age_Group
ORDER BY Termination_Rate_Percentage DESC; 

-- Gender-wise Attrition
SELECT
    gender,
    COUNT(employee_id) AS Total_Employees,
    SUM(CASE WHEN status = 'active' THEN 1 ELSE 0 END) AS Active_Employees,
    SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END) AS Terminated_Employees,
    ROUND(
        SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(employee_id),
        2
    ) AS Termination_Rate_Percentage
FROM employees
GROUP BY gender
ORDER BY Termination_Rate_Percentage DESC;

-- Employment Type-wise Attrition Analysis
SELECT
    employment_type,
    COUNT(employee_id) AS Total_Employees,
    SUM(CASE WHEN status = 'active' THEN 1 ELSE 0 END) AS Active_Employees,
    SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END) AS Terminated_Employees,
    ROUND(
        SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(employee_id),
        2
    ) AS Termination_Rate_Percentage
FROM employees
GROUP BY employment_type
ORDER BY Termination_Rate_Percentage DESC;

-- Termination Reason-wise Employee Count
SELECT
    reason,
    COUNT(employee_id) AS Total_Terminations
FROM employment_history
WHERE event_type = 'termination'
GROUP BY reason
ORDER BY Total_Terminations DESC;

-- Voluntary vs Other Terminations

SELECT
    termination_type,
    COUNT(employee_id) AS Total_Employees
FROM employees
WHERE status = 'terminated'
GROUP BY termination_type
ORDER BY Total_Employees DESC;

-- Voluntary Termination Reasons
SELECT
    e.termination_type,
    h.reason,
    COUNT(h.employee_id) AS Total_Employees
FROM employees e
JOIN employment_history h
    ON e.employee_id = h.employee_id
WHERE e.termination_type = 'voluntary'
  AND h.event_type = 'termination'
GROUP BY e.termination_type, h.reason
ORDER BY Total_Employees DESC;

-- Attrition by Year and Termination Type

SELECT
    YEAR(termination_date) AS Termination_Year,
    termination_type,
    COUNT(employee_id) AS Total_Terminations
FROM employees
WHERE status = 'terminated'
GROUP BY YEAR(termination_date), termination_type
ORDER BY Termination_Year, Total_Terminations DESC;

-- Root Analysis Of Attrition 
-- Fulfilment Department – Termination Reason Analysis

SELECT
    d.department_name,
    h.reason AS termination_reason,
    e.termination_type,
    COUNT(DISTINCT h.employee_id) AS total_employees
FROM employment_history h
JOIN jobs j
    ON h.from_job_id = j.job_id
JOIN departments d
    ON j.department_id = d.department_id
JOIN employees e
    ON h.employee_id = e.employee_id
WHERE h.event_type = 'termination'
  AND d.department_name = 'Fulfilment'
GROUP BY
    d.department_name,
    h.reason,
    e.termination_type
ORDER BY total_employees DESC;

-- Department-wise promotion analysis
SELECT
    d.department_name,
    COUNT(h.event_id) AS Total_Promotions,
    COUNT(DISTINCT h.employee_id) AS Unique_Promoted_Employees,
    COUNT(DISTINCT e.employee_id) AS Total_Employees,
    ROUND(
        COUNT(DISTINCT h.employee_id) * 100.0 /
        COUNT(DISTINCT e.employee_id), 2
    ) AS Promotion_Percentage
FROM employment_history h
JOIN jobs j
    ON h.to_job_id = j.job_id
JOIN departments d
    ON j.department_id = d.department_id
JOIN employees e
    ON h.employee_id = e.employee_id
WHERE h.event_type = 'promotion'
GROUP BY d.department_id, d.department_name
ORDER BY Promotion_Percentage DESC;

SELECT
    d.department_name,
    COALESCE(p.Total_Promotions, 0) AS Total_Promotions,
    COALESCE(p.Unique_Promoted_Employees, 0) AS Unique_Promoted_Employees,
    COUNT(e.employee_id) AS Total_Employees,
    ROUND(
        COALESCE(p.Unique_Promoted_Employees, 0) * 100.0
        / COUNT(e.employee_id), 2
    ) AS Promotion_Percentage
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
LEFT JOIN (
    SELECT
        j.department_id,
        COUNT(h.event_id) AS Total_Promotions,
        COUNT(DISTINCT h.employee_id) AS Unique_Promoted_Employees
    FROM employment_history h
    JOIN jobs j
        ON h.to_job_id = j.job_id
    WHERE h.event_type = 'promotion'
    GROUP BY j.department_id
) p
    ON d.department_id = p.department_id
GROUP BY
    d.department_id,
    d.department_name,
    p.Total_Promotions,
    p.Unique_Promoted_Employees
ORDER BY Promotion_Percentage DESC;

SELECT
    d.department_name,

    SUM(CASE
        WHEN e.status = 'terminated' THEN 1
        ELSE 0
    END) AS Terminated_Employee,

    SUM(CASE
        WHEN e.status = 'active' THEN 1
        ELSE 0
    END) AS Active_Employee,

    COUNT(e.employee_id) AS Total_Employee,

    ROUND(
        SUM(CASE
            WHEN e.status = 'terminated' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(e.employee_id),
        2
    ) AS Termination_Rate

FROM employees AS e
JOIN departments AS d
    ON d.department_id = e.department_id

GROUP BY d.department_name
ORDER BY Termination_Rate DESC;

WITH Fulfilment_Terminations AS (
    SELECT
        h.employee_id,
        h.event_date AS termination_date,
        h.reason AS termination_reason
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Promotion_History AS (
    SELECT
        h.employee_id,
        COUNT(h.event_id) AS Total_Promotions,
        MAX(h.event_date) AS Last_Promotion_Date
    FROM employment_history h
    WHERE h.event_type = 'promotion'
    GROUP BY h.employee_id
)

SELECT
    COUNT(ft.employee_id) AS Total_Terminated_Employees,

    SUM(
        CASE
            WHEN ph.employee_id IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS Promoted_Employees,

    SUM(
        CASE
            WHEN ph.employee_id IS NULL THEN 1
            ELSE 0
        END
    ) AS Never_Promoted_Employees,

    ROUND(
        SUM(CASE WHEN ph.employee_id IS NOT NULL THEN 1 ELSE 0 END)
        * 100.0 / COUNT(ft.employee_id), 2
    ) AS Promoted_Percentage,

    ROUND(
        SUM(CASE WHEN ph.employee_id IS NULL THEN 1 ELSE 0 END)
        * 100.0 / COUNT(ft.employee_id), 2
    ) AS Never_Promoted_Percentage

FROM Fulfilment_Terminations ft
LEFT JOIN Promotion_History ph
    ON ft.employee_id = ph.employee_id
   AND ph.Last_Promotion_Date < ft.termination_date;
   
   WITH Fulfilment_Terminations AS (
    SELECT
        h.employee_id,
        h.event_date AS termination_date,
        h.reason AS termination_reason
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Promotion_History AS (
    SELECT
        employee_id,
        COUNT(event_id) AS Total_Promotions,
        MAX(event_date) AS Last_Promotion_Date
    FROM employment_history
    WHERE event_type = 'promotion'
    GROUP BY employee_id
)

SELECT
    ft.termination_reason,
    COUNT(*) AS Total_Employees,

    SUM(CASE
        WHEN ph.employee_id IS NOT NULL THEN 1
        ELSE 0
    END) AS Promoted_Employees,

    SUM(CASE
        WHEN ph.employee_id IS NULL THEN 1
        ELSE 0
    END) AS Never_Promoted_Employees,

    ROUND(
        SUM(CASE WHEN ph.employee_id IS NOT NULL THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Promoted_Percentage

FROM Fulfilment_Terminations ft
LEFT JOIN Promotion_History ph
    ON ft.employee_id = ph.employee_id
   AND ph.Last_Promotion_Date < ft.termination_date

GROUP BY ft.termination_reason
ORDER BY Total_Employees DESC;

SELECT
    COUNT(DISTINCT p.employee_id) AS Promotions_After_Termination
FROM employment_history t
JOIN employment_history p
    ON t.employee_id = p.employee_id
WHERE t.event_type = 'termination'
  AND p.event_type = 'promotion'
  AND p.event_date > t.event_date
  AND EXISTS (
      SELECT 1
      FROM jobs j
      JOIN departments d
          ON j.department_id = d.department_id
      WHERE j.job_id = t.from_job_id
        AND d.department_name = 'Fulfilment'
  );
  
  WITH Fulfilment_Terminations AS (
    SELECT
        h.employee_id,
        h.event_date AS termination_date,
        h.reason AS termination_reason
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Promotion_History AS (
    SELECT
        ft.employee_id,
        COUNT(h.event_id) AS Total_Promotions,
        MAX(h.event_date) AS Last_Promotion_Date
    FROM Fulfilment_Terminations ft
    JOIN employment_history h
        ON ft.employee_id = h.employee_id
    WHERE h.event_type = 'promotion'
      AND h.event_date < ft.termination_date
    GROUP BY ft.employee_id
)

SELECT
    ft.termination_reason,
    COUNT(*) AS Total_Employees,
    COUNT(ph.employee_id) AS Promoted_Employees,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MONTH,
                ph.Last_Promotion_Date,
                ft.termination_date
            )
        ), 2
    ) AS Avg_Months_After_Last_Promotion

FROM Fulfilment_Terminations ft
LEFT JOIN Promotion_History ph
    ON ft.employee_id = ph.employee_id

GROUP BY ft.termination_reason
ORDER BY Total_Employees DESC;

WITH Fulfilment_Terminations AS (
    SELECT
        h.employee_id,
        h.event_date AS termination_date,
        h.reason AS termination_reason
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Salary_History AS (
    SELECT
        ft.employee_id,
        ft.termination_reason,

        MIN(
            CASE
                WHEN c.reason = 'hire' THEN c.new_pay
            END
        ) AS Starting_Salary,

        MAX(
            CASE
                WHEN c.effective_date <= ft.termination_date
                THEN c.new_pay
            END
        ) AS Last_Salary

    FROM Fulfilment_Terminations ft
    JOIN compensation_changes c
        ON ft.employee_id = c.employee_id
       AND c.effective_date <= ft.termination_date

    GROUP BY
        ft.employee_id,
        ft.termination_reason
)

SELECT
    termination_reason,
    COUNT(employee_id) AS Total_Employees,

    ROUND(AVG(Starting_Salary), 2) AS Avg_Starting_Salary,

    ROUND(AVG(Last_Salary), 2) AS Avg_Last_Salary,

    ROUND(AVG(Last_Salary - Starting_Salary), 2) AS Avg_Salary_Increase,

    ROUND(
        AVG(
            (Last_Salary - Starting_Salary)
            * 100.0 / NULLIF(Starting_Salary, 0)
        ), 2
    ) AS Avg_Salary_Growth_Percentage

FROM Salary_History
GROUP BY termination_reason
ORDER BY Total_Employees DESC;

WITH Fulfilment_Terminations AS (
    SELECT
        h.employee_id,
        h.event_date AS termination_date,
        h.reason AS termination_reason
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Salary_Ranked AS (
    SELECT
        ft.employee_id,
        ft.termination_reason,
        c.reason AS salary_change_reason,
        c.pay_basis,
        c.new_pay,
        c.effective_date,

        ROW_NUMBER() OVER (
            PARTITION BY ft.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS latest_rank

    FROM Fulfilment_Terminations ft
    JOIN compensation_changes c
        ON ft.employee_id = c.employee_id
       AND c.effective_date <= ft.termination_date
),

Starting_Salary AS (
    SELECT
        ft.employee_id,
        ft.termination_reason,
        c.pay_basis,
        c.new_pay AS starting_salary
    FROM Fulfilment_Terminations ft
    JOIN compensation_changes c
        ON ft.employee_id = c.employee_id
    WHERE c.reason = 'hire'
),

Latest_Salary AS (
    SELECT
        employee_id,
        termination_reason,
        pay_basis,
        new_pay AS last_salary
    FROM Salary_Ranked
    WHERE latest_rank = 1
)

SELECT
    l.termination_reason,
    l.pay_basis,
    COUNT(*) AS Total_Employees,

    ROUND(AVG(s.starting_salary), 2) AS Avg_Starting_Salary,

    ROUND(AVG(l.last_salary), 2) AS Avg_Last_Salary,

    ROUND(
        AVG(l.last_salary - s.starting_salary), 2
    ) AS Avg_Salary_Increase,

    ROUND(
        AVG(
            (l.last_salary - s.starting_salary)
            * 100.0 / NULLIF(s.starting_salary, 0)
        ), 2
    ) AS Avg_Salary_Growth_Percentage

FROM Latest_Salary l
JOIN Starting_Salary s
    ON l.employee_id = s.employee_id
   AND l.pay_basis = s.pay_basis

GROUP BY
    l.termination_reason,
    l.pay_basis

ORDER BY
    l.termination_reason,
    l.pay_basis;
    
WITH Fulfilment_Employees AS (

    -- Active Fulfilment employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Status,
        e.job_id,
        CURDATE() AS Cutoff_Date
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'

    UNION ALL

    -- Terminated Fulfilment employees
    SELECT
        h.employee_id,
        'Terminated' AS Employee_Status,
        h.from_job_id AS job_id,
        h.event_date AS Cutoff_Date
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Starting_Salary AS (
    SELECT
        employee_id,
        new_pay AS Starting_Pay
    FROM compensation_changes
    WHERE reason = 'hire'
),

Salary_Ranked AS (
    SELECT
        fe.employee_id,
        fe.Employee_Status,
        fe.job_id,
        c.pay_basis,
        c.new_pay AS Latest_Pay,

        ROW_NUMBER() OVER (
            PARTITION BY fe.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS rn

    FROM Fulfilment_Employees fe
    JOIN compensation_changes c
        ON fe.employee_id = c.employee_id
       AND c.effective_date <= fe.Cutoff_Date
),

Employee_Salary_Growth AS (
    SELECT
        sr.employee_id,
        sr.Employee_Status,
        j.grade,
        sr.pay_basis,
        ss.Starting_Pay,
        sr.Latest_Pay,

        sr.Latest_Pay - ss.Starting_Pay AS Salary_Increase,

        (sr.Latest_Pay - ss.Starting_Pay)
        * 100.0 / NULLIF(ss.Starting_Pay, 0)
            AS Salary_Growth_Percentage

    FROM Salary_Ranked sr
    JOIN Starting_Salary ss
        ON sr.employee_id = ss.employee_id
    JOIN jobs j
        ON sr.job_id = j.job_id
    WHERE sr.rn = 1
)

SELECT
    Employee_Status,
    grade,
    pay_basis,
    COUNT(employee_id) AS Total_Employees,

    ROUND(AVG(Starting_Pay), 2) AS Avg_Starting_Pay,
    ROUND(AVG(Latest_Pay), 2) AS Avg_Latest_Pay,

    ROUND(AVG(Salary_Increase), 2) AS Avg_Salary_Increase,

    ROUND(AVG(Salary_Growth_Percentage), 2)
        AS Avg_Salary_Growth_Percentage

FROM Employee_Salary_Growth

GROUP BY
    Employee_Status,
    grade,
    pay_basis

ORDER BY
    grade,
    pay_basis,
    Employee_Status;
    
    WITH Fulfilment_Employees AS (
    SELECT
        e.employee_id,
        'Active' AS Employee_Status,
        e.job_id,
        CURDATE() AS Cutoff_Date
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'

    UNION ALL

    SELECT
        h.employee_id,
        'Terminated' AS Employee_Status,
        h.from_job_id AS job_id,
        h.event_date AS Cutoff_Date
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Salary_Ranked AS (
    SELECT
        fe.employee_id,
        fe.Employee_Status,
        fe.job_id,
        fe.Cutoff_Date,
        c.pay_basis,
        c.new_pay,
        c.effective_date,

        ROW_NUMBER() OVER (
            PARTITION BY fe.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS rn

    FROM Fulfilment_Employees fe
    JOIN compensation_changes c
        ON fe.employee_id = c.employee_id
       AND c.effective_date <= fe.Cutoff_Date
),

Employee_Salary AS (
    SELECT
        sr.employee_id,
        sr.Employee_Status,
        j.grade,
        sr.pay_basis,
        e.hire_date,
        sr.Cutoff_Date,

        ss.new_pay AS Starting_Pay,
        sr.new_pay AS Latest_Pay,

        TIMESTAMPDIFF(
            DAY, e.hire_date, sr.Cutoff_Date
        ) / 365.25 AS Tenure_Years

    FROM Salary_Ranked sr
    JOIN employees e
        ON sr.employee_id = e.employee_id
    JOIN jobs j
        ON sr.job_id = j.job_id
    JOIN compensation_changes ss
        ON sr.employee_id = ss.employee_id
       AND ss.reason = 'hire'
    WHERE sr.rn = 1
      AND j.grade IN ('G1', 'G2', 'G3')
      AND sr.pay_basis = 'hourly'
)

SELECT
    Employee_Status,
    grade,
    COUNT(employee_id) AS Total_Employees,

    ROUND(AVG(Tenure_Years), 2) AS Avg_Tenure_Years,

    ROUND(AVG(Starting_Pay), 2) AS Avg_Starting_Pay,

    ROUND(AVG(Latest_Pay), 2) AS Avg_Latest_Pay,

    ROUND(
        AVG(Latest_Pay - Starting_Pay), 2
    ) AS Avg_Total_Pay_Increase,

    ROUND(
        AVG(
            (Latest_Pay - Starting_Pay)
            / NULLIF(Tenure_Years, 0)
        ), 2
    ) AS Avg_Annual_Pay_Increase

FROM Employee_Salary
GROUP BY Employee_Status, grade
ORDER BY grade, Employee_Status;

WITH Fulfilment_Employees AS (
    SELECT
        e.employee_id,
        'Active' AS Employee_Status,
        j.grade
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
    JOIN jobs j
        ON e.job_id = j.job_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'

    UNION ALL

    SELECT
        h.employee_id,
        'Terminated' AS Employee_Status,
        j.grade
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Increment_Count AS (
    SELECT
        employee_id,
        COUNT(
            CASE WHEN reason = 'merit' THEN 1 END
        ) AS Merit_Increments
    FROM compensation_changes
    GROUP BY employee_id
)

SELECT
    fe.Employee_Status,
    fe.grade,

    COUNT(fe.employee_id) AS Total_Employees,

    SUM(CASE
        WHEN COALESCE(ic.Merit_Increments, 0) = 0
        THEN 1 ELSE 0
    END) AS Zero_Merit_Increment,

    SUM(CASE
        WHEN ic.Merit_Increments = 1
        THEN 1 ELSE 0
    END) AS One_Merit_Increment,

    SUM(CASE
        WHEN ic.Merit_Increments >= 2
        THEN 1 ELSE 0
    END) AS Two_Or_More_Merit_Increments,

    ROUND(
        AVG(COALESCE(ic.Merit_Increments, 0)), 2
    ) AS Avg_Merit_Increments,

    ROUND(
        SUM(CASE
            WHEN COALESCE(ic.Merit_Increments, 0) = 0
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(fe.employee_id),
        2
    ) AS Zero_Increment_Percentage

FROM Fulfilment_Employees fe
LEFT JOIN Increment_Count ic
    ON fe.employee_id = ic.employee_id

WHERE fe.grade IN ('G1', 'G2', 'G3')

GROUP BY
    fe.Employee_Status,
    fe.grade

ORDER BY
    fe.grade,
    fe.Employee_Status;
    
    WITH Fulfilment_Employees AS (
    -- Active employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Status,
        j.grade,
        CURDATE() AS Cutoff_Date
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
    JOIN jobs j
        ON e.job_id = j.job_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'

    UNION ALL

    -- Terminated employees
    SELECT
        h.employee_id,
        'Terminated' AS Employee_Status,
        j.grade,
        h.event_date AS Cutoff_Date
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Ranked_Reviews AS (
    SELECT
        fe.employee_id,
        fe.Employee_Status,
        fe.grade,
        pr.rating,
        pr.rating_label,
        pr.review_date,

        ROW_NUMBER() OVER (
            PARTITION BY fe.employee_id
            ORDER BY pr.review_date DESC, pr.review_id DESC
        ) AS rn

    FROM Fulfilment_Employees fe
    JOIN performance_reviews pr
        ON fe.employee_id = pr.employee_id
       AND pr.review_date <= fe.Cutoff_Date

    WHERE fe.grade IN ('G1', 'G2', 'G3')
),

Latest_Reviews AS (
    SELECT
        employee_id,
        Employee_Status,
        grade,
        rating,
        rating_label
    FROM Ranked_Reviews
    WHERE rn = 1
)

SELECT
    fe.Employee_Status,
    fe.grade,

    COUNT(fe.employee_id) AS Total_Employees,

    COUNT(lr.employee_id) AS Employees_With_Review,

    SUM(CASE
        WHEN lr.rating_label = 'Meets' THEN 1 ELSE 0
    END) AS Meets_Expectations,

    SUM(CASE
        WHEN lr.rating_label = 'Exceeds' THEN 1 ELSE 0
    END) AS Exceeds_Expectations,

    SUM(CASE
        WHEN lr.rating_label = 'Far exceeds' THEN 1 ELSE 0
    END) AS Far_Exceeds_Expectations,

    SUM(CASE
        WHEN lr.rating_label = 'Partially meets' THEN 1 ELSE 0
    END) AS Partially_Meets,

    SUM(CASE
        WHEN lr.rating_label = 'Does not meet' THEN 1 ELSE 0
    END) AS Does_Not_Meet,

    ROUND(AVG(lr.rating), 2) AS Avg_Performance_Rating

FROM Fulfilment_Employees fe
LEFT JOIN Latest_Reviews lr
    ON fe.employee_id = lr.employee_id

WHERE fe.grade IN ('G1', 'G2', 'G3')

GROUP BY
    fe.Employee_Status,
    fe.grade

ORDER BY
    fe.grade,
    fe.Employee_Status;
    
WITH Fulfilment_Employees AS (

    -- Active employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Status,
        j.grade,
        CURDATE() AS Cutoff_Date
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
    JOIN jobs j
        ON e.job_id = j.job_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'

    UNION ALL

    -- Terminated employees
    SELECT
        h.employee_id,
        'Terminated' AS Employee_Status,
        j.grade,
        h.event_date AS Cutoff_Date
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Ranked_Surveys AS (
    SELECT
        fe.employee_id,
        fe.Employee_Status,
        fe.grade,

        sr.engagement,
        sr.manager_support,
        sr.pay_fairness,
        sr.workload_manageable,
        sr.growth_opportunity,
        sr.intent_to_stay,
        sr.enps_score,
        sr.survey_date,

        ROW_NUMBER() OVER (
            PARTITION BY fe.employee_id
            ORDER BY sr.survey_date DESC, sr.response_id DESC
        ) AS rn

    FROM Fulfilment_Employees fe
    JOIN survey_responses sr
        ON fe.employee_id = sr.employee_id
       AND sr.survey_date <= fe.Cutoff_Date

    WHERE fe.grade IN ('G1', 'G2', 'G3')
),

Latest_Surveys AS (
    SELECT *
    FROM Ranked_Surveys
    WHERE rn = 1
)

SELECT
    fe.Employee_Status,
    fe.grade,

    COUNT(fe.employee_id) AS Total_Employees,

    COUNT(ls.employee_id) AS Employees_With_Survey,

    ROUND(
        COUNT(ls.employee_id) * 100.0
        / COUNT(fe.employee_id), 2
    ) AS Survey_Coverage_Percentage,

    ROUND(AVG(ls.engagement), 2) AS Avg_Engagement,

    ROUND(AVG(ls.manager_support), 2) AS Avg_Manager_Support,

    ROUND(AVG(ls.pay_fairness), 2) AS Avg_Pay_Fairness,

    ROUND(AVG(ls.workload_manageable), 2) AS Avg_Workload_Manageable,

    ROUND(AVG(ls.growth_opportunity), 2) AS Avg_Growth_Opportunity,

    ROUND(AVG(ls.intent_to_stay), 2) AS Avg_Intent_To_Stay,

    ROUND(AVG(ls.enps_score), 2) AS Avg_ENPS

FROM Fulfilment_Employees fe

LEFT JOIN Latest_Surveys ls
    ON fe.employee_id = ls.employee_id

WHERE fe.grade IN ('G1', 'G2', 'G3')

GROUP BY
    fe.Employee_Status,
    fe.grade

ORDER BY
    fe.grade,
    fe.Employee_Status;
    
SELECT
    e.gender,
    e.employment_type,
    j.grade,
    j.pay_type,
    COUNT(DISTINCT e.employee_id) AS Total_Employees
FROM employment_history h
JOIN employees e
    ON h.employee_id = e.employee_id
JOIN jobs j
    ON h.from_job_id = j.job_id
JOIN departments d
    ON j.department_id = d.department_id
WHERE h.event_type = 'termination'
  AND h.reason = 'Better opportunity'
  AND d.department_name = 'Fulfilment'
GROUP BY
    e.gender,
    e.employment_type,
    j.grade,
    j.pay_type
ORDER BY Total_Employees DESC;

SELECT
    j.grade,
    COUNT(DISTINCT e.employee_id) AS Total_Employees,

    ROUND(
        AVG(
            DATEDIFF(e.termination_date, e.hire_date) / 365.25
        ), 2
    ) AS Avg_Tenure_Years,

    ROUND(
        MIN(
            DATEDIFF(e.termination_date, e.hire_date) / 365.25
        ), 2
    ) AS Min_Tenure_Years,

    ROUND(
        MAX(
            DATEDIFF(e.termination_date, e.hire_date) / 365.25
        ), 2
    ) AS Max_Tenure_Years

FROM employees e
JOIN jobs j
    ON e.job_id = j.job_id
JOIN departments d
    ON e.department_id = d.department_id

WHERE e.status = 'terminated'
  AND e.termination_reason = 'Better opportunity'
  AND d.department_name = 'Fulfilment'

GROUP BY j.grade
ORDER BY Total_Employees DESC;

WITH Better_Opportunity_Employees AS (
    SELECT
        h.employee_id,
        h.event_date AS Termination_Date,
        j.grade
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
),

Promotion_History AS (
    SELECT
        b.employee_id,
        COUNT(p.event_id) AS Total_Promotions
    FROM Better_Opportunity_Employees b
    LEFT JOIN employment_history p
        ON b.employee_id = p.employee_id
       AND p.event_type = 'promotion'
       AND p.event_date < b.Termination_Date
    GROUP BY b.employee_id
)

SELECT
    b.grade,

    COUNT(b.employee_id) AS Total_Employees,

    SUM(CASE
        WHEN p.Total_Promotions >= 1 THEN 1
        ELSE 0
    END) AS Promoted_Employees,

    SUM(CASE
        WHEN p.Total_Promotions = 0 THEN 1
        ELSE 0
    END) AS Never_Promoted_Employees,

    ROUND(
        SUM(CASE
            WHEN p.Total_Promotions >= 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(b.employee_id),
        2
    ) AS Promotion_Percentage,

    ROUND(AVG(p.Total_Promotions), 2) AS Avg_Promotions

FROM Better_Opportunity_Employees b
JOIN Promotion_History p
    ON b.employee_id = p.employee_id

GROUP BY b.grade
ORDER BY b.grade;

WITH Better_Opportunity_Employees AS (
    SELECT
        h.employee_id,
        h.event_date AS Termination_Date,
        j.grade
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
),

Starting_Salary AS (
    SELECT
        employee_id,
        new_pay AS Starting_Pay,
        pay_basis
    FROM compensation_changes
    WHERE reason = 'hire'
),

Ranked_Latest_Salary AS (
    SELECT
        b.employee_id,
        c.new_pay AS Latest_Pay,
        c.pay_basis,

        ROW_NUMBER() OVER (
            PARTITION BY b.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS rn

    FROM Better_Opportunity_Employees b
    JOIN compensation_changes c
        ON b.employee_id = c.employee_id
       AND c.effective_date <= b.Termination_Date
)

SELECT
    b.grade,
    s.pay_basis,

    COUNT(b.employee_id) AS Total_Employees,

    ROUND(AVG(s.Starting_Pay), 2) AS Avg_Starting_Pay,

    ROUND(AVG(l.Latest_Pay), 2) AS Avg_Latest_Pay,

    ROUND(
        AVG(l.Latest_Pay - s.Starting_Pay), 2
    ) AS Avg_Total_Increase,

    ROUND(
        (
            AVG(l.Latest_Pay) - AVG(s.Starting_Pay)
        ) * 100.0 / NULLIF(AVG(s.Starting_Pay), 0),
        2
    ) AS Salary_Growth_Percentage

FROM Better_Opportunity_Employees b
JOIN Starting_Salary s
    ON b.employee_id = s.employee_id
JOIN Ranked_Latest_Salary l
    ON b.employee_id = l.employee_id
   AND l.rn = 1

GROUP BY b.grade, s.pay_basis
ORDER BY b.grade, s.pay_basis;

WITH Better_Opportunity_Employees AS (
    SELECT
        h.employee_id,
        h.event_date AS Termination_Date,
        j.grade
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
),

Increment_Count AS (
    SELECT
        b.employee_id,
        b.grade,

        COUNT(
            CASE
                WHEN c.reason = 'merit' THEN 1
            END
        ) AS Merit_Increments

    FROM Better_Opportunity_Employees b
    LEFT JOIN compensation_changes c
        ON b.employee_id = c.employee_id
       AND c.effective_date <= b.Termination_Date

    GROUP BY
        b.employee_id,
        b.grade
)

SELECT
    grade,

    COUNT(employee_id) AS Total_Employees,

    SUM(CASE
        WHEN Merit_Increments = 0 THEN 1
        ELSE 0
    END) AS Zero_Merit_Increment,

    SUM(CASE
        WHEN Merit_Increments = 1 THEN 1
        ELSE 0
    END) AS One_Merit_Increment,

    SUM(CASE
        WHEN Merit_Increments >= 2 THEN 1
        ELSE 0
    END) AS Two_Or_More_Increments,

    ROUND(AVG(Merit_Increments), 2) AS Avg_Merit_Increments,

    ROUND(
        SUM(CASE
            WHEN Merit_Increments = 0 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(employee_id),
        2
    ) AS Zero_Increment_Percentage

FROM Increment_Count
GROUP BY grade
ORDER BY grade;

WITH Better_Opportunity_Employees AS (
    SELECT
        h.employee_id,
        h.event_date AS Termination_Date,
        j.grade
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
),

Ranked_Reviews AS (
    SELECT
        b.employee_id,
        b.grade,
        pr.rating,
        pr.rating_label,
        pr.review_date,

        ROW_NUMBER() OVER (
            PARTITION BY b.employee_id
            ORDER BY pr.review_date DESC, pr.review_id DESC
        ) AS rn

    FROM Better_Opportunity_Employees b
    JOIN performance_reviews pr
        ON b.employee_id = pr.employee_id
       AND pr.review_date <= b.Termination_Date
),

Latest_Reviews AS (
    SELECT *
    FROM Ranked_Reviews
    WHERE rn = 1
)

SELECT
    b.grade,

    COUNT(b.employee_id) AS Total_Employees,

    COUNT(l.employee_id) AS Employees_With_Review,

    SUM(CASE
        WHEN l.rating_label = 'Meets' THEN 1 ELSE 0
    END) AS Meets_Expectations,

    SUM(CASE
        WHEN l.rating_label = 'Exceeds' THEN 1 ELSE 0
    END) AS Exceeds_Expectations,

    SUM(CASE
        WHEN l.rating_label = 'Far exceeds' THEN 1 ELSE 0
    END) AS Far_Exceeds_Expectations,

    SUM(CASE
        WHEN l.rating_label = 'Partially meets' THEN 1 ELSE 0
    END) AS Partially_Meets,

    SUM(CASE
        WHEN l.rating_label = 'Does not meet' THEN 1 ELSE 0
    END) AS Does_Not_Meet,

    ROUND(AVG(l.rating), 2) AS Avg_Performance_Rating

FROM Better_Opportunity_Employees b
LEFT JOIN Latest_Reviews l
    ON b.employee_id = l.employee_id

GROUP BY b.grade
ORDER BY b.grade;

WITH Better_Opportunity_Employees AS (
    SELECT
        h.employee_id,
        h.event_date AS Termination_Date,
        j.grade
    FROM employment_history h
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
),

Ranked_Surveys AS (
    SELECT
        b.employee_id,
        b.grade,

        sr.engagement,
        sr.manager_support,
        sr.pay_fairness,
        sr.workload_manageable,
        sr.growth_opportunity,
        sr.intent_to_stay,
        sr.enps_score,

        ROW_NUMBER() OVER (
            PARTITION BY b.employee_id
            ORDER BY sr.survey_date DESC, sr.response_id DESC
        ) AS rn

    FROM Better_Opportunity_Employees b
    JOIN survey_responses sr
        ON b.employee_id = sr.employee_id
       AND sr.survey_date <= b.Termination_Date
),

Latest_Surveys AS (
    SELECT *
    FROM Ranked_Surveys
    WHERE rn = 1
)

SELECT
    b.grade,

    COUNT(DISTINCT b.employee_id) AS Total_Employees,

    COUNT(ls.employee_id) AS Employees_With_Survey,

    ROUND(
        COUNT(ls.employee_id) * 100.0 /
        COUNT(DISTINCT b.employee_id), 2
    ) AS Survey_Coverage_Percentage,

    ROUND(AVG(ls.engagement), 2) AS Avg_Engagement,

    ROUND(AVG(ls.manager_support), 2) AS Avg_Manager_Support,

    ROUND(AVG(ls.pay_fairness), 2) AS Avg_Pay_Fairness,

    ROUND(AVG(ls.workload_manageable), 2) AS Avg_Workload_Manageable,

    ROUND(AVG(ls.growth_opportunity), 2) AS Avg_Growth_Opportunity,

    ROUND(AVG(ls.intent_to_stay), 2) AS Avg_Intent_To_Stay,

    ROUND(AVG(ls.enps_score), 2) AS Avg_ENPS

FROM Better_Opportunity_Employees b
LEFT JOIN Latest_Surveys ls
    ON b.employee_id = ls.employee_id

GROUP BY b.grade
ORDER BY b.grade;

WITH Employee_Groups AS (

    -- Better Opportunity se leave karne wale G1 employees
    SELECT
        e.employee_id,
        'Better Opportunity' AS Employee_Group,
        e.hire_date,
        h.event_date AS Cutoff_Date
    FROM employees e
    JOIN employment_history h
        ON e.employee_id = h.employee_id
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'

    UNION ALL

    -- Currently active Fulfilment G1 employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Group,
        e.hire_date,
        CURRENT_DATE AS Cutoff_Date
    FROM employees e
    JOIN jobs j
        ON e.job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'
),

Compensation_Ranked AS (
    SELECT
        eg.employee_id,
        c.reason,
        c.new_pay,
        c.effective_date,

        ROW_NUMBER() OVER (
            PARTITION BY eg.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS rn

    FROM Employee_Groups eg
    JOIN compensation_changes c
        ON eg.employee_id = c.employee_id
       AND c.effective_date <= eg.Cutoff_Date
),

Pay_Summary AS (
    SELECT
        employee_id,

        MAX(CASE
            WHEN reason = 'hire' THEN new_pay
        END) AS Starting_Pay,

        MAX(CASE
            WHEN rn = 1 THEN new_pay
        END) AS Latest_Pay

    FROM Compensation_Ranked
    GROUP BY employee_id
),

Employee_Metrics AS (
    SELECT
        eg.employee_id,
        eg.Employee_Group,

        TIMESTAMPDIFF(
            DAY,
            eg.hire_date,
            eg.Cutoff_Date
        ) / 365.25 AS Tenure_Years,

        ps.Starting_Pay,
        ps.Latest_Pay,

        COALESCE(m.Merit_Increments, 0) AS Merit_Increments,
        COALESCE(p.Total_Promotions, 0) AS Total_Promotions

    FROM Employee_Groups eg

    LEFT JOIN Pay_Summary ps
        ON eg.employee_id = ps.employee_id

    LEFT JOIN (
        SELECT
            eg.employee_id,
            COUNT(c.change_id) AS Merit_Increments
        FROM Employee_Groups eg
        LEFT JOIN compensation_changes c
            ON eg.employee_id = c.employee_id
           AND c.reason = 'merit'
           AND c.effective_date <= eg.Cutoff_Date
        GROUP BY eg.employee_id
    ) m
        ON eg.employee_id = m.employee_id

    LEFT JOIN (
        SELECT
            eg.employee_id,
            COUNT(h.event_id) AS Total_Promotions
        FROM Employee_Groups eg
        LEFT JOIN employment_history h
            ON eg.employee_id = h.employee_id
           AND h.event_type = 'promotion'
           AND h.event_date < eg.Cutoff_Date
        GROUP BY eg.employee_id
    ) p
        ON eg.employee_id = p.employee_id
)

SELECT
    Employee_Group,

    COUNT(employee_id) AS Total_Employees,

    ROUND(AVG(Tenure_Years), 2) AS Avg_Tenure_Years,

    ROUND(AVG(Merit_Increments), 2) AS Avg_Merit_Increments,

    ROUND(
        SUM(Merit_Increments) /
        NULLIF(SUM(Tenure_Years), 0),
        2
    ) AS Merit_Increments_Per_Year,

    ROUND(AVG(Total_Promotions), 2) AS Avg_Promotions,

    ROUND(AVG(Starting_Pay), 2) AS Avg_Starting_Pay,

    ROUND(AVG(Latest_Pay), 2) AS Avg_Latest_Pay,

    ROUND(
        AVG(Latest_Pay - Starting_Pay),
        2
    ) AS Avg_Total_Pay_Increase,

    ROUND(
        AVG(
            (Latest_Pay - Starting_Pay) /
            NULLIF(Tenure_Years, 0)
        ),
        2
    ) AS Avg_Annual_Pay_Increase

FROM Employee_Metrics
GROUP BY Employee_Group
ORDER BY Employee_Group;

WITH Employee_Groups AS (

    -- Better Opportunity employees
    SELECT
        e.employee_id,
        'Better Opportunity' AS Employee_Group,
        e.hire_date,
        YEAR(e.hire_date) AS Hire_Year
    FROM employees e
    JOIN employment_history h
        ON e.employee_id = h.employee_id
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'

    UNION ALL

    -- Active G1 employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Group,
        e.hire_date,
        YEAR(e.hire_date) AS Hire_Year
    FROM employees e
    JOIN jobs j
        ON e.job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'
),

Starting_Pay AS (
    SELECT
        eg.employee_id,
        eg.Employee_Group,
        eg.Hire_Year,
        c.new_pay AS Starting_Pay,
        c.pay_basis

    FROM Employee_Groups eg
    JOIN compensation_changes c
        ON eg.employee_id = c.employee_id
       AND c.reason = 'hire'
),

Pay_Band_Comparison AS (
    SELECT
        sp.*,
        pb.band_min,
        pb.band_midpoint,
        pb.band_max

    FROM Starting_Pay sp
    JOIN pay_bands pb
        ON sp.Hire_Year = pb.year
       AND pb.grade = 'G1'
       AND pb.band_family = 'standard'
       AND pb.pay_basis = sp.pay_basis
)

SELECT
    Employee_Group,

    COUNT(employee_id) AS Total_Employees,

    ROUND(AVG(Starting_Pay), 2) AS Avg_Starting_Pay,

    ROUND(AVG(band_min), 2) AS Avg_Band_Min,

    ROUND(AVG(band_midpoint), 2) AS Avg_Band_Midpoint,

    ROUND(AVG(band_max), 2) AS Avg_Band_Max,

    ROUND(
        AVG(Starting_Pay - band_midpoint),
        2
    ) AS Avg_Difference_From_Midpoint,

    ROUND(
        AVG(Starting_Pay * 100.0 / NULLIF(band_midpoint, 0)),
        2
    ) AS Starting_Pay_As_Percentage_Of_Midpoint,

    SUM(
        CASE
            WHEN Starting_Pay < band_midpoint THEN 1
            ELSE 0
        END
    ) AS Employees_Below_Midpoint,

    SUM(
        CASE
            WHEN Starting_Pay >= band_midpoint THEN 1
            ELSE 0
        END
    ) AS Employees_At_Or_Above_Midpoint

FROM Pay_Band_Comparison
GROUP BY Employee_Group;

WITH Employee_Groups AS (

    -- Better Opportunity se leave karne wale G1 employees
    SELECT
        e.employee_id,
        'Better Opportunity' AS Employee_Group,
        h.event_date AS Cutoff_Date,
        j.grade,
        j.band_family,
        j.pay_type AS pay_basis
    FROM employees e
    JOIN employment_history h
        ON e.employee_id = h.employee_id
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'

    UNION ALL

    -- Active G1 employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Group,
        CURRENT_DATE AS Cutoff_Date,
        j.grade,
        j.band_family,
        j.pay_type AS pay_basis
    FROM employees e
    JOIN jobs j
        ON e.job_id = j.job_id
    JOIN departments d
        ON e.department_id = d.department_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'
),

Ranked_Compensation AS (
    SELECT
        eg.employee_id,
        eg.Employee_Group,
        eg.grade,
        eg.band_family,
        eg.pay_basis,

        c.reason,
        c.new_pay,
        c.effective_date,

        ROW_NUMBER() OVER (
            PARTITION BY eg.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS rn

    FROM Employee_Groups eg
    JOIN compensation_changes c
        ON eg.employee_id = c.employee_id
       AND c.effective_date <= eg.Cutoff_Date
),

Employee_Pay AS (
    SELECT
        employee_id,
        Employee_Group,
        grade,
        band_family,
        pay_basis,

        MAX(CASE
            WHEN reason = 'hire' THEN new_pay
        END) AS Starting_Pay,

        MAX(CASE
            WHEN reason = 'hire' THEN YEAR(effective_date)
        END) AS Starting_Year,

        MAX(CASE
            WHEN rn = 1 THEN new_pay
        END) AS Latest_Pay,

        MAX(CASE
            WHEN rn = 1 THEN YEAR(effective_date)
        END) AS Latest_Year

    FROM Ranked_Compensation
    GROUP BY
        employee_id,
        Employee_Group,
        grade,
        band_family,
        pay_basis
),

Band_Comparison AS (
    SELECT
        ep.*,

        start_band.band_midpoint AS Starting_Midpoint,

        latest_band.band_midpoint AS Latest_Midpoint

    FROM Employee_Pay ep

    LEFT JOIN pay_bands start_band
        ON ep.grade = start_band.grade
       AND ep.band_family = start_band.band_family
       AND ep.pay_basis = start_band.pay_basis
       AND ep.Starting_Year = start_band.year

    LEFT JOIN pay_bands latest_band
        ON ep.grade = latest_band.grade
       AND ep.band_family = latest_band.band_family
       AND ep.pay_basis = latest_band.pay_basis
       AND ep.Latest_Year = latest_band.year
)

SELECT
    Employee_Group,

    COUNT(employee_id) AS Total_Employees,

    COUNT(Starting_Midpoint) AS Employees_With_Starting_Band,

    COUNT(Latest_Midpoint) AS Employees_With_Latest_Band,

    ROUND(AVG(Starting_Pay), 2) AS Avg_Starting_Pay,

    ROUND(AVG(Starting_Midpoint), 2) AS Avg_Starting_Midpoint,

    ROUND(
        AVG(Starting_Pay * 100.0 /
        NULLIF(Starting_Midpoint, 0)), 2
    ) AS Starting_Pay_Position_Percentage,

    ROUND(AVG(Latest_Pay), 2) AS Avg_Latest_Pay,

    ROUND(AVG(Latest_Midpoint), 2) AS Avg_Latest_Midpoint,

    ROUND(
        AVG(Latest_Pay * 100.0 /
        NULLIF(Latest_Midpoint, 0)), 2
    ) AS Latest_Pay_Position_Percentage,

    ROUND(
        AVG(
            (Latest_Pay * 100.0 / NULLIF(Latest_Midpoint, 0))
            -
            (Starting_Pay * 100.0 / NULLIF(Starting_Midpoint, 0))
        ), 2
    ) AS Change_In_Pay_Position

FROM Band_Comparison
GROUP BY Employee_Group;

WITH Employee_Groups AS (

    -- Better Opportunity G1 employees
    SELECT
        e.employee_id,
        'Better Opportunity' AS Employee_Group,
        h.event_date AS Cutoff_Date,
        j.grade,
        j.band_family,
        j.pay_type AS pay_basis
    FROM employees e
    JOIN employment_history h
        ON e.employee_id = h.employee_id
    JOIN jobs j
        ON h.from_job_id = j.job_id
    JOIN departments d
        ON j.department_id = d.department_id
    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'

    UNION ALL

    -- Active G1 employees
    SELECT
        e.employee_id,
        'Active' AS Employee_Group,
        CURRENT_DATE AS Cutoff_Date,
        j.grade,
        j.band_family,
        j.pay_type AS pay_basis
    FROM employees e
    JOIN jobs j
        ON e.job_id = j.job_id
    JOIN departments d
        ON e.department_id = d.department_id
    WHERE e.status = 'active'
      AND d.department_name = 'Fulfilment'
      AND j.grade = 'G1'
),

Ranked_Pay AS (
    SELECT
        eg.employee_id,
        eg.Employee_Group,
        eg.grade,
        eg.band_family,
        eg.pay_basis,

        c.reason,
        c.new_pay,
        c.effective_date,

        ROW_NUMBER() OVER (
            PARTITION BY eg.employee_id
            ORDER BY c.effective_date DESC, c.change_id DESC
        ) AS rn

    FROM Employee_Groups eg
    JOIN compensation_changes c
        ON eg.employee_id = c.employee_id
       AND c.effective_date <= eg.Cutoff_Date
),

Employee_Pay AS (
    SELECT
        employee_id,
        Employee_Group,
        grade,
        band_family,
        pay_basis,

        MAX(CASE
            WHEN reason = 'hire' THEN new_pay
        END) AS Starting_Pay,

        MAX(CASE
            WHEN reason = 'hire' THEN YEAR(effective_date)
        END) AS Starting_Year,

        MAX(CASE
            WHEN rn = 1 THEN new_pay
        END) AS Latest_Pay,

        MAX(CASE
            WHEN rn = 1 THEN YEAR(effective_date)
        END) AS Latest_Year

    FROM Ranked_Pay
    GROUP BY
        employee_id,
        Employee_Group,
        grade,
        band_family,
        pay_basis
),

Matched_Bands AS (
    SELECT
        ep.*,
        sb.band_midpoint AS Starting_Midpoint,
        lb.band_midpoint AS Latest_Midpoint

    FROM Employee_Pay ep

    JOIN pay_bands sb
        ON ep.grade = sb.grade
       AND ep.band_family = sb.band_family
       AND ep.pay_basis = sb.pay_basis
       AND ep.Starting_Year = sb.year

    JOIN pay_bands lb
        ON ep.grade = lb.grade
       AND ep.band_family = lb.band_family
       AND ep.pay_basis = lb.pay_basis
       AND ep.Latest_Year = lb.year
),

Position_Analysis AS (
    SELECT
        *,
        Starting_Pay * 100.0 /
            NULLIF(Starting_Midpoint, 0) AS Starting_Position,

        Latest_Pay * 100.0 /
            NULLIF(Latest_Midpoint, 0) AS Latest_Position

    FROM Matched_Bands
)

SELECT
    Employee_Group,

    COUNT(employee_id) AS Comparable_Employees,

    ROUND(AVG(Starting_Pay), 2) AS Avg_Starting_Pay,

    ROUND(AVG(Latest_Pay), 2) AS Avg_Latest_Pay,

    ROUND(AVG(Starting_Position), 2) AS Avg_Starting_Position,

    ROUND(AVG(Latest_Position), 2) AS Avg_Latest_Position,

    ROUND(
        AVG(Latest_Position - Starting_Position), 2
    ) AS Change_In_Pay_Position

FROM Position_Analysis
GROUP BY Employee_Group;

WITH Better_Opportunity_Employees AS (
    SELECT
        h.employee_id,
        h.event_date AS Termination_Date,
        e.hire_date,
        j.grade,

        TIMESTAMPDIFF(
            DAY,
            e.hire_date,
            h.event_date
        ) / 365.25 AS Tenure_Years

    FROM employment_history h

    JOIN employees e
        ON h.employee_id = e.employee_id

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    WHERE h.event_type = 'termination'
      AND h.reason = 'Better opportunity'
      AND d.department_name = 'Fulfilment'
),

Tenure_Groups AS (
    SELECT
        employee_id,
        grade,
        Tenure_Years,

        CASE
            WHEN Tenure_Years < 0.5 THEN '0-6 Months'
            WHEN Tenure_Years < 1 THEN '6-12 Months'
            WHEN Tenure_Years < 2 THEN '1-2 Years'
            WHEN Tenure_Years < 3 THEN '2-3 Years'
            ELSE '3+ Years'
        END AS Tenure_Group,

        CASE
            WHEN Tenure_Years < 0.5 THEN 1
            WHEN Tenure_Years < 1 THEN 2
            WHEN Tenure_Years < 2 THEN 3
            WHEN Tenure_Years < 3 THEN 4
            ELSE 5
        END AS Sort_Order

    FROM Better_Opportunity_Employees
)

SELECT
    grade,
    Tenure_Group,

    COUNT(employee_id) AS Total_Employees,

    ROUND(AVG(Tenure_Years), 2) AS Avg_Tenure_Years,

    ROUND(
        COUNT(employee_id) * 100.0 /
        SUM(COUNT(employee_id)) OVER (PARTITION BY grade),
        2
    ) AS Grade_Wise_Exit_Percentage

FROM Tenure_Groups

GROUP BY
    grade,
    Tenure_Group,
    Sort_Order

ORDER BY
    grade,
    Sort_Order;

WITH Fulfilment_Terminations AS (
    SELECT
        h.employee_id,
        h.reason AS Termination_Reason,
        j.grade,

        TIMESTAMPDIFF(
            DAY,
            e.hire_date,
            h.event_date
        ) / 365.25 AS Tenure_Years

    FROM employment_history h

    JOIN employees e
        ON h.employee_id = e.employee_id

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),

Tenure_Groups AS (
    SELECT
        employee_id,
        Termination_Reason,
        grade,

        CASE
            WHEN Tenure_Years < 0.5 THEN '0-6 Months'
            WHEN Tenure_Years < 1 THEN '6-12 Months'
            WHEN Tenure_Years < 2 THEN '1-2 Years'
            WHEN Tenure_Years < 3 THEN '2-3 Years'
            ELSE '3+ Years'
        END AS Tenure_Group,

        CASE
            WHEN Tenure_Years < 0.5 THEN 1
            WHEN Tenure_Years < 1 THEN 2
            WHEN Tenure_Years < 2 THEN 3
            WHEN Tenure_Years < 3 THEN 4
            ELSE 5
        END AS Sort_Order

    FROM Fulfilment_Terminations
),

Reason_Summary AS (
    SELECT
        grade,
        Tenure_Group,
        Sort_Order,
        Termination_Reason,
        COUNT(DISTINCT employee_id) AS Total_Employees

    FROM Tenure_Groups

    GROUP BY
        grade,
        Tenure_Group,
        Sort_Order,
        Termination_Reason
)

SELECT
    grade,
    Tenure_Group,
    Termination_Reason,
    Total_Employees,

    ROUND(
        Total_Employees * 100.0 /
        SUM(Total_Employees) OVER (
            PARTITION BY grade, Tenure_Group
        ),
        2
    ) AS Reason_Percentage

FROM Reason_Summary

ORDER BY
    grade,
    Sort_Order,
    Total_Employees DESC;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        h.reason AS Exit_Reason,
        h.event_date AS Termination_Date,
        e.hire_date,
        j.grade,

        TIMESTAMPDIFF(
            DAY,
            e.hire_date,
            h.event_date
        ) / 365.25 AS Tenure_Years

    FROM employment_history h

    JOIN employees e
        ON h.employee_id = e.employee_id

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
),

Tenure_Groups AS (
    SELECT
        employee_id,
        grade,
        Exit_Reason,

        CASE
            WHEN Tenure_Years < 0.5 THEN '0-6 Months'
            WHEN Tenure_Years < 1 THEN '6-12 Months'
            WHEN Tenure_Years < 2 THEN '1-2 Years'
            WHEN Tenure_Years < 3 THEN '2-3 Years'
            ELSE '3+ Years'
        END AS Tenure_Group,

        CASE
            WHEN Tenure_Years < 0.5 THEN 1
            WHEN Tenure_Years < 1 THEN 2
            WHEN Tenure_Years < 2 THEN 3
            WHEN Tenure_Years < 3 THEN 4
            ELSE 5
        END AS Sort_Order

    FROM Voluntary_Exits
),

Exit_Summary AS (
    SELECT
        grade,
        Tenure_Group,
        Sort_Order,
        Exit_Reason,
        COUNT(DISTINCT employee_id) AS Total_Employees

    FROM Tenure_Groups

    GROUP BY
        grade,
        Tenure_Group,
        Sort_Order,
        Exit_Reason
)

SELECT
    grade,
    Tenure_Group,
    Exit_Reason,
    Total_Employees,

    ROUND(
        Total_Employees * 100.0 /
        SUM(Total_Employees) OVER (
            PARTITION BY grade, Tenure_Group
        ),
        2
    ) AS Reason_Percentage

FROM Exit_Summary

ORDER BY
    grade,
    Sort_Order,
    Total_Employees DESC;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        h.reason AS Exit_Reason,
        h.from_location_id AS Location_ID,
        j.grade

    FROM employment_history h

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
),

Location_Summary AS (
    SELECT
        Location_ID,
        grade,
        Exit_Reason,
        COUNT(DISTINCT employee_id) AS Total_Employees

    FROM Voluntary_Exits

    GROUP BY
        Location_ID,
        grade,
        Exit_Reason
)

SELECT
    Location_ID,
    grade,
    Exit_Reason,
    Total_Employees,

    ROUND(
        Total_Employees * 100.0 /
        SUM(Total_Employees) OVER (
            PARTITION BY Location_ID, grade
        ),
        2
    ) AS Reason_Percentage

FROM Location_Summary

ORDER BY
    Location_ID,
    grade,
    Total_Employees DESC;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        l.city,
        l.state,
        l.location_type,
        h.reason AS Exit_Reason

    FROM employment_history h

    JOIN employees e
        ON h.employee_id = e.employee_id

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
),

Location_Summary AS (
    SELECT
        COALESCE(city, 'Remote / Unknown') AS City,
        state,
        location_type,
        Exit_Reason,
        COUNT(DISTINCT employee_id) AS Total_Exits

    FROM Voluntary_Exits

    GROUP BY
        city,
        state,
        location_type,
        Exit_Reason
)

SELECT
    City,
    state,
    location_type,
    Exit_Reason,
    Total_Exits,

    ROUND(
        Total_Exits * 100.0 /
        SUM(Total_Exits) OVER (
            PARTITION BY City, state, location_type
        ),
        2
    ) AS Reason_Percentage

FROM Location_Summary

ORDER BY
    City,
    Total_Exits DESC;
    
SELECT
    l.city,
    l.state,

    COUNT(e.employee_id) AS Total_Employees,

    SUM(
        CASE
            WHEN e.status = 'active' THEN 1
            ELSE 0
        END
    ) AS Active_Employees,

    SUM(
        CASE
            WHEN e.status = 'terminated' THEN 1
            ELSE 0
        END
    ) AS Terminated_Employees,

    ROUND(
        SUM(
            CASE
                WHEN e.status = 'terminated' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(e.employee_id),
        2
    ) AS Termination_Share

FROM employees e

JOIN departments d
    ON e.department_id = d.department_id

JOIN locations l
    ON e.location_id = l.location_id

WHERE d.department_name = 'Fulfilment'

GROUP BY
    l.city,
    l.state

ORDER BY
    Termination_Share DESC;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        COALESCE(l.city, 'Unknown') AS City,
        l.state,
        j.grade,
        h.reason AS Exit_Reason

    FROM employment_history h

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
)

SELECT
    City,
    state,
    grade,

    COUNT(DISTINCT employee_id) AS Total_Voluntary_Exits,

    COUNT(DISTINCT CASE
        WHEN Exit_Reason = 'Better opportunity'
        THEN employee_id
    END) AS Better_Opportunity_Exits,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Better opportunity'
            THEN employee_id
        END) * 100.0 /
        COUNT(DISTINCT employee_id),
        2
    ) AS Better_Opportunity_Percentage

FROM Voluntary_Exits

GROUP BY
    City,
    state,
    grade

ORDER BY
    City,
    Better_Opportunity_Exits DESC;
    
WITH Better_Opportunity_Exits AS (
    SELECT
        h.employee_id,
        l.city,
        l.state,
        j.grade,

        TIMESTAMPDIFF(
            DAY,
            e.hire_date,
            h.event_date
        ) / 365.25 AS Tenure_Years

    FROM employment_history h

    JOIN employees e
        ON h.employee_id = e.employee_id

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason = 'Better opportunity'
),

Tenure_Groups AS (
    SELECT
        employee_id,
        COALESCE(city, 'Unknown') AS City,
        state,
        grade,

        CASE
            WHEN Tenure_Years < 0.5 THEN '0-6 Months'
            WHEN Tenure_Years < 1 THEN '6-12 Months'
            WHEN Tenure_Years < 2 THEN '1-2 Years'
            WHEN Tenure_Years < 3 THEN '2-3 Years'
            ELSE '3+ Years'
        END AS Tenure_Group,

        CASE
            WHEN Tenure_Years < 0.5 THEN 1
            WHEN Tenure_Years < 1 THEN 2
            WHEN Tenure_Years < 2 THEN 3
            WHEN Tenure_Years < 3 THEN 4
            ELSE 5
        END AS Sort_Order

    FROM Better_Opportunity_Exits
)

SELECT
    City,
    state,
    grade,
    Tenure_Group,

    COUNT(DISTINCT employee_id) AS Total_Exits,

    ROUND(
        COUNT(DISTINCT employee_id) * 100.0 /
        SUM(COUNT(DISTINCT employee_id)) OVER (
            PARTITION BY City, state, grade
        ),
        2
    ) AS Tenure_Percentage

FROM Tenure_Groups

GROUP BY
    City,
    state,
    grade,
    Tenure_Group,
    Sort_Order

ORDER BY
    City,
    grade,
    Sort_Order;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        l.city,
        l.state,
        j.grade,
        h.reason AS Exit_Reason,

        TIMESTAMPDIFF(
            DAY,
            e.hire_date,
            h.event_date
        ) / 365.25 AS Tenure_Years

    FROM employment_history h

    JOIN employees e
        ON h.employee_id = e.employee_id

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
),

Tenure_Groups AS (
    SELECT
        employee_id,
        COALESCE(city, 'Unknown') AS City,
        state,
        grade,
        Exit_Reason,

        CASE
            WHEN Tenure_Years < 0.5 THEN '0-6 Months'
            WHEN Tenure_Years < 1 THEN '6-12 Months'
            WHEN Tenure_Years < 2 THEN '1-2 Years'
            WHEN Tenure_Years < 3 THEN '2-3 Years'
            ELSE '3+ Years'
        END AS Tenure_Group,

        CASE
            WHEN Tenure_Years < 0.5 THEN 1
            WHEN Tenure_Years < 1 THEN 2
            WHEN Tenure_Years < 2 THEN 3
            WHEN Tenure_Years < 3 THEN 4
            ELSE 5
        END AS Sort_Order

    FROM Voluntary_Exits
)

SELECT
    City,
    state,
    grade,
    Tenure_Group,

    COUNT(DISTINCT employee_id) AS Total_Voluntary_Exits,

    COUNT(DISTINCT CASE
        WHEN Exit_Reason = 'Better opportunity'
        THEN employee_id
    END) AS Better_Opportunity_Exits,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Better opportunity'
            THEN employee_id
        END) * 100.0 /
        COUNT(DISTINCT employee_id),
        2
    ) AS Better_Opportunity_Share

FROM Tenure_Groups

GROUP BY
    City,
    state,
    grade,
    Tenure_Group,
    Sort_Order

ORDER BY
    City,
    grade,
    Sort_Order;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        l.city,
        l.state,
        j.job_title,
        j.grade,
        h.reason AS Exit_Reason

    FROM employment_history h

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
)

SELECT
    city,
    state,
    grade,
    job_title,

    COUNT(DISTINCT employee_id) AS Total_Voluntary_Exits,

    COUNT(DISTINCT CASE
        WHEN Exit_Reason = 'Better opportunity'
        THEN employee_id
    END) AS Better_Opportunity_Exits,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Better opportunity'
            THEN employee_id
        END) * 100.0 /
        COUNT(DISTINCT employee_id),
        2
    ) AS Better_Opportunity_Percentage

FROM Voluntary_Exits

GROUP BY
    city,
    state,
    grade,
    job_title

HAVING COUNT(DISTINCT employee_id) >= 10

ORDER BY
    city,
    grade,
    Better_Opportunity_Exits DESC;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        h.from_manager_id AS Manager_ID,
        COALESCE(l.city, 'Unknown') AS City,
        j.grade,
        j.job_title,
        h.reason AS Exit_Reason

    FROM employment_history h

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
)

SELECT
    Manager_ID,
    City,
    grade,
    job_title,

    COUNT(DISTINCT employee_id) AS Total_Voluntary_Exits,

    COUNT(DISTINCT CASE
        WHEN Exit_Reason = 'Better opportunity'
        THEN employee_id
    END) AS Better_Opportunity_Exits,

    COUNT(DISTINCT CASE
        WHEN Exit_Reason = 'Manager or team'
        THEN employee_id
    END) AS Manager_Team_Exits,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Better opportunity'
            THEN employee_id
        END) * 100.0 /
        COUNT(DISTINCT employee_id),
        2
    ) AS Better_Opportunity_Percentage

FROM Voluntary_Exits

GROUP BY
    Manager_ID,
    City,
    grade,
    job_title

HAVING COUNT(DISTINCT employee_id) >= 10

ORDER BY
    Total_Voluntary_Exits DESC;
    
WITH Voluntary_Exits AS (
    SELECT
        h.employee_id,
        h.from_manager_id AS Manager_ID,
        COALESCE(l.city, 'Unknown') AS City,
        h.reason AS Exit_Reason

    FROM employment_history h

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
      AND h.reason IN (
          'Better opportunity',
          'Personal reasons',
          'Career change',
          'Return to school',
          'Relocation',
          'Compensation',
          'Manager or team',
          'Commute'
      )
),

Manager_Summary AS (
    SELECT
        Manager_ID,
        City,

        COUNT(DISTINCT employee_id) AS Total_Voluntary_Exits,

        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Better opportunity'
            THEN employee_id
        END) AS Better_Opportunity_Exits,

        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Manager or team'
            THEN employee_id
        END) AS Manager_Team_Exits

    FROM Voluntary_Exits

    GROUP BY
        Manager_ID,
        City
)

SELECT
    Manager_ID,
    City,
    Total_Voluntary_Exits,
    Better_Opportunity_Exits,
    Manager_Team_Exits,

    ROUND(
        Better_Opportunity_Exits * 100.0 /
        Total_Voluntary_Exits,
        2
    ) AS Better_Opportunity_Percentage,

    ROUND(
        Manager_Team_Exits * 100.0 /
        Total_Voluntary_Exits,
        2
    ) AS Manager_Team_Percentage

FROM Manager_Summary

WHERE Total_Voluntary_Exits >= 10

ORDER BY
    Manager_Team_Percentage DESC,
    Total_Voluntary_Exits DESC;
    
WITH Termination_Records AS (
    SELECT
        h.employee_id,
        h.from_manager_id AS Manager_ID,
        COALESCE(l.city, 'Unknown') AS City,
        h.reason AS Exit_Reason,

        CASE
            WHEN h.reason IN (
                'Better opportunity',
                'Personal reasons',
                'Career change',
                'Return to school',
                'Relocation',
                'Compensation',
                'Manager or team',
                'Commute'
            ) THEN 'Voluntary'

            WHEN h.reason = 'End of seasonal assignment'
                THEN 'End of Assignment'

            ELSE 'Involuntary'
        END AS Exit_Type

    FROM employment_history h

    JOIN jobs j
        ON h.from_job_id = j.job_id

    JOIN departments d
        ON j.department_id = d.department_id

    LEFT JOIN locations l
        ON h.from_location_id = l.location_id

    WHERE h.event_type = 'termination'
      AND d.department_name = 'Fulfilment'
),



Manager_Summary AS (
    SELECT
        Manager_ID,
        City,

        COUNT(DISTINCT employee_id) AS Total_Terminations,

        COUNT(DISTINCT CASE
            WHEN Exit_Type = 'Voluntary'
            THEN employee_id
        END) AS Voluntary_Exits,

        COUNT(DISTINCT CASE
            WHEN Exit_Type = 'End of Assignment'
            THEN employee_id
        END) AS Seasonal_Exits,

        COUNT(DISTINCT CASE
            WHEN Exit_Type = 'Involuntary'
            THEN employee_id
        END) AS Involuntary_Exits,

        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Better opportunity'
            THEN employee_id
        END) AS Better_Opportunity_Exits,

        COUNT(DISTINCT CASE
            WHEN Exit_Reason = 'Manager or team'
            THEN employee_id
        END) AS Manager_Team_Exits

    FROM Termination_Records

    GROUP BY
        Manager_ID,
        City
)

SELECT
    Manager_ID,
    City,
    Total_Terminations,
    Voluntary_Exits,
    Seasonal_Exits,
    Involuntary_Exits,
    Better_Opportunity_Exits,
    Manager_Team_Exits,

    ROUND(
        Voluntary_Exits * 100.0 /
        Total_Terminations,
        2
    ) AS Voluntary_Exit_Percentage,

    ROUND(
        Manager_Team_Exits * 100.0 /
        Total_Terminations,
        2
    ) AS Manager_Team_Percentage

FROM Manager_Summary

WHERE Total_Terminations >= 10

ORDER BY
    Manager_Team_Exits DESC,
    Total_Terminations DESC;
    
-- Employee Performance Analysis

DESCRIBE performance_reviews;

SELECT
    rating,
    rating_label,

    COUNT(review_id) AS Total_Reviews,

    COUNT(DISTINCT employee_id) AS Employees_Reviewed,

    ROUND(AVG(self_rating), 2) AS Avg_Self_Rating

FROM performance_reviews

GROUP BY
    rating,
    rating_label

ORDER BY
    rating;
    
SELECT
    d.department_name AS Department_Name,

    COUNT(r.review_id) AS Total_Reviews,

    COUNT(DISTINCT r.employee_id) AS Employees_Reviewed,

    ROUND(AVG(r.rating), 2) AS Average_Rating,

    ROUND(AVG(r.self_rating), 2) AS Average_Self_Rating,

    SUM(
        CASE
            WHEN r.rating >= 3 THEN 1
            ELSE 0
        END
    ) AS Meets_Or_Above,

    ROUND(
        SUM(
            CASE
                WHEN r.rating >= 3 THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(r.rating), 0),
        2
    ) AS Meets_Or_Above_Percentage

FROM performance_reviews AS r

JOIN jobs AS j
    ON r.job_id = j.job_id

JOIN departments AS d
    ON j.department_id = d.department_id

GROUP BY
    d.department_id,
    d.department_name

ORDER BY
    Average_Rating DESC;
    
SELECT
    j.grade AS Grade,

    COUNT(r.review_id) AS Total_Reviews,

    COUNT(DISTINCT r.employee_id) AS Employees_Reviewed,

    ROUND(AVG(r.rating), 2) AS Average_Rating,

    ROUND(AVG(r.self_rating), 2) AS Average_Self_Rating,

    SUM(
        CASE
            WHEN r.rating >= 3 THEN 1
            ELSE 0
        END
    ) AS Meets_Or_Above,

    ROUND(
        SUM(
            CASE
                WHEN r.rating >= 3 THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(r.rating), 0),
        2
    ) AS Meets_Or_Above_Percentage

FROM performance_reviews AS r

JOIN jobs AS j
    ON r.job_id = j.job_id

GROUP BY
    j.grade

ORDER BY
    j.grade,
    Meets_Or_Above_Percentage DESC ;
    
SELECT
    r.review_year AS Year,

    COUNT(r.review_id) AS Total_Reviews,

    COUNT(DISTINCT r.employee_id) AS Employees_Reviewed,

    ROUND(AVG(r.rating), 2) AS Average_Rating,

    SUM(
        CASE
            WHEN r.rating >= 3 THEN 1
            ELSE 0
        END
    ) AS Meets_Or_Above,

    ROUND(
        SUM(
            CASE
                WHEN r.rating >= 3 THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(r.rating), 0),
        2
    ) AS Meets_Or_Above_Percentage

FROM performance_reviews AS r

GROUP BY
    r.review_year

ORDER BY
    r.review_year;
    
DESCRIBE compensation_changes;

SELECT
    reason,
    pay_basis,

    COUNT(change_id) AS Total_Changes,

    COUNT(DISTINCT employee_id) AS Unique_Employees,

    ROUND(
        AVG(new_pay - previous_pay),
        2
    ) AS Average_Pay_Increase,

    ROUND(
        AVG(
            (new_pay - previous_pay) /
            NULLIF(previous_pay, 0)
        ) * 100,
        2
    ) AS Average_Change_Percentage

FROM compensation_changes

GROUP BY
    reason,
    pay_basis

ORDER BY
    reason,
    pay_basis;
    
SELECT
    change_id,
    employee_id,
    effective_date,
    previous_pay,
    new_pay,

    ROUND(
        new_pay - previous_pay,
        2
    ) AS Pay_Increase,

    ROUND(
        (new_pay - previous_pay) /
        NULLIF(previous_pay, 0) * 100,
        2
    ) AS Growth_Percentage

FROM compensation_changes

WHERE reason = 'promotion'
  AND pay_basis = 'annual'
  AND previous_pay IS NOT NULL
  AND previous_pay <> 0

ORDER BY Growth_Percentage DESC

LIMIT 20;

SELECT
    employee_id,
    change_id,
    effective_date,
    reason,
    job_id,
    pay_basis,
    previous_pay,
    new_pay,

    ROUND(
        new_pay - previous_pay,
        2
    ) AS Pay_Increase,

    ROUND(
        (new_pay - previous_pay) /
        NULLIF(previous_pay, 0) * 100,
        2
    ) AS Growth_Percentage

FROM compensation_changes

WHERE employee_id IN (
    1135,
    1248,
    675,
    2534,
    1064
)

ORDER BY
    employee_id,
    effective_date,
    change_id;
    
WITH Compensation_History AS (
    SELECT
        employee_id,
        change_id,
        effective_date,
        reason,
        pay_basis,

        LAG(pay_basis) OVER (
            PARTITION BY employee_id
            ORDER BY effective_date, change_id
        ) AS Previous_Pay_Basis

    FROM compensation_changes
)

SELECT
    Previous_Pay_Basis,
    pay_basis AS Current_Pay_Basis,

    COUNT(change_id) AS Total_Promotion_Changes,

    COUNT(DISTINCT employee_id) AS Unique_Employees

FROM Compensation_History

WHERE reason = 'promotion'

GROUP BY
    Previous_Pay_Basis,
    pay_basis

ORDER BY
    Total_Promotion_Changes DESC;
    
WITH Compensation_History AS (
    SELECT
        employee_id,
        change_id,
        effective_date,
        reason,
        pay_basis,
        previous_pay,
        new_pay,

        LAG(pay_basis) OVER (
            PARTITION BY employee_id
            ORDER BY effective_date, change_id
        ) AS Previous_Pay_Basis

    FROM compensation_changes
)

SELECT
    pay_basis AS Pay_Basis,

    COUNT(change_id) AS Total_Promotions,

    COUNT(DISTINCT employee_id) AS Unique_Employees,

    ROUND(
        AVG(new_pay - previous_pay),
        2
    ) AS Average_Pay_Increase,

    ROUND(
        AVG(
            (new_pay - previous_pay) /
            NULLIF(previous_pay, 0)
        ) * 100,
        2
    ) AS Average_Growth_Percentage

FROM Compensation_History

WHERE reason = 'promotion'
  AND Previous_Pay_Basis = pay_basis
  AND previous_pay IS NOT NULL
  AND previous_pay <> 0

GROUP BY
    pay_basis

ORDER BY
    pay_basis;
    
WITH Merit_Review_Matches AS (
    SELECT
        cc.change_id,
        cc.employee_id,
        cc.effective_date,
        cc.pay_basis,
        cc.previous_pay,
        cc.new_pay,

        pr.rating,
        pr.rating_label,
        pr.review_date,

        ROW_NUMBER() OVER (
            PARTITION BY cc.change_id
            ORDER BY
                pr.review_date DESC,
                pr.review_id DESC
        ) AS rn

    FROM compensation_changes AS cc

    JOIN performance_reviews AS pr
        ON cc.employee_id = pr.employee_id
       AND pr.review_date < cc.effective_date

    WHERE cc.reason = 'merit'
)

SELECT
    rating,
    rating_label,
    pay_basis,

    COUNT(change_id) AS Total_Merit_Changes,

    COUNT(DISTINCT employee_id) AS Unique_Employees,

    ROUND(
        AVG(new_pay - previous_pay),
        2
    ) AS Average_Pay_Increase,

    ROUND(
        AVG(
            (new_pay - previous_pay) /
            NULLIF(previous_pay, 0)
        ) * 100,
        2
    ) AS Average_Growth_Percentage

FROM Merit_Review_Matches

WHERE rn = 1
  AND rating IS NOT NULL
  AND previous_pay IS NOT NULL
  AND new_pay IS NOT NULL
  AND previous_pay <> 0

GROUP BY
    rating,
    rating_label,
    pay_basis

ORDER BY
    rating,
    pay_basis;
    
WITH Merit_Review_Gap AS (
    SELECT
        cc.change_id,
        cc.employee_id,
        cc.effective_date,
        cc.pay_basis,
        cc.previous_pay,
        cc.new_pay,

        pr.rating,
        pr.rating_label,
        pr.review_date,

        DATEDIFF(
            cc.effective_date,
            pr.review_date
        ) AS Review_Gap_Days,

        ROW_NUMBER() OVER (
            PARTITION BY cc.change_id
            ORDER BY
                pr.review_date DESC,
                pr.review_id DESC
        ) AS rn

    FROM compensation_changes AS cc

    JOIN performance_reviews AS pr
        ON cc.employee_id = pr.employee_id
       AND pr.review_date < cc.effective_date

    WHERE cc.reason = 'merit'
)

SELECT
    rating,
    rating_label,
    pay_basis,

    COUNT(change_id) AS Total_Merit_Changes,

    COUNT(DISTINCT employee_id) AS Unique_Employees,

    ROUND(
        AVG(Review_Gap_Days),
        2
    ) AS Average_Review_Gap_Days,

    MAX(Review_Gap_Days) AS Maximum_Review_Gap_Days,

    MIN(Review_Gap_Days) AS Minimum_Review_Gap_Days

FROM Merit_Review_Gap

WHERE rn = 1
  AND rating IS NOT NULL

GROUP BY
    rating,
    rating_label,
    pay_basis

ORDER BY
    rating,
    pay_basis;
    
WITH Promotion_Reviews AS (
    SELECT
        cc.change_id,
        cc.employee_id,
        cc.effective_date,
        cc.pay_basis,

        pr.rating,
        pr.rating_label,
        pr.review_date,

        ROW_NUMBER() OVER (
            PARTITION BY cc.change_id
            ORDER BY
                pr.review_date DESC,
                pr.review_id DESC
        ) AS rn

    FROM compensation_changes AS cc

    JOIN performance_reviews AS pr
        ON cc.employee_id = pr.employee_id
       AND pr.review_date < cc.effective_date

    WHERE cc.reason = 'promotion'
)

SELECT
    rating,
    rating_label,

    COUNT(change_id) AS Total_Promotion_Changes,

    COUNT(DISTINCT employee_id) AS Unique_Employees_Promoted

FROM Promotion_Reviews

WHERE rn = 1
  AND rating IS NOT NULL

GROUP BY
    rating,
    rating_label

ORDER BY
    rating;
    
WITH Data_Cutoff AS (
    SELECT
        MAX(effective_date) AS Data_End_Date
    FROM compensation_changes
),

Ranked_Reviews AS (
    SELECT
        pr.employee_id,
        pr.review_id,
        pr.review_date,
        pr.rating,
        pr.rating_label,

        ROW_NUMBER() OVER (
            PARTITION BY pr.employee_id
            ORDER BY
                pr.review_date DESC,
                pr.review_id DESC
        ) AS rn

    FROM performance_reviews AS pr

    CROSS JOIN Data_Cutoff AS dc

    WHERE pr.review_date IS NOT NULL
      AND pr.review_date <=
          DATE_SUB(dc.Data_End_Date, INTERVAL 12 MONTH)
),

Employee_Promotion AS (
    SELECT
        rr.employee_id,
        rr.rating,
        rr.rating_label,
        rr.review_date,

        CASE
            WHEN EXISTS (
                SELECT 1
                FROM compensation_changes AS cc
                WHERE cc.employee_id = rr.employee_id
                  AND cc.reason = 'promotion'
                  AND cc.effective_date > rr.review_date
                  AND cc.effective_date <=
                      DATE_ADD(rr.review_date, INTERVAL 12 MONTH)
            )
            THEN 1
            ELSE 0
        END AS Promoted_Within_12_Months

    FROM Ranked_Reviews AS rr

    WHERE rr.rn = 1
)

SELECT
    rating,
    rating_label,

    COUNT(DISTINCT employee_id) AS Total_Employees,

    SUM(Promoted_Within_12_Months) AS Promoted_Employees,

    COUNT(DISTINCT employee_id) -
    SUM(Promoted_Within_12_Months) AS Not_Promoted_Employees,

    ROUND(
        SUM(Promoted_Within_12_Months) * 100.0 /
        COUNT(DISTINCT employee_id),
        2
    ) AS Promotion_Rate_Percentage

FROM Employee_Promotion

GROUP BY
    rating,
    rating_label

ORDER BY
    rating;
    
DESCRIBE pay_bands;

SELECT
    grade,
    band_family,
    year,
    pay_basis,
    COUNT(*) AS Total_Records

FROM pay_bands

GROUP BY
    grade,
    band_family,
    year,
    pay_basis

ORDER BY
    grade,
    year,
    band_family;
    
SELECT *
FROM pay_bands
ORDER BY
    grade,
    year,
    pay_basis
LIMIT 20;

DESCRIBE jobs;

SELECT DISTINCT pay_type
FROM jobs;

SELECT DISTINCT pay_basis
FROM pay_bands;