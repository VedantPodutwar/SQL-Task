-- Challenge 2: Company & Employees


-- Create company table
CREATE TABLE company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(50)
);

-- Create employee table
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary double,
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES company(company_id)
);

-- Insert companies
INSERT INTO company VALUES
(1, 'TCS'),
(2, 'Infosys'),
(3, 'Wipro'),
(4, 'Accenture');

-- Insert employees
INSERT INTO employee VALUES
(101, 'Amit', 50000, 1),
(102, 'Riya', 60000, 1),
(103, 'Kunal', 55000, 2),
(104, 'Sneha', 65000, 3);

-- List employees working in each company
SELECT c.company_name, e.emp_name
FROM company c
JOIN employee e ON c.company_id = e.company_id;

-- Find companies with no employees
SELECT c.company_name
FROM company c
LEFT JOIN employee e ON c.company_id = e.company_id
WHERE e.emp_id IS NULL;

-- Show company name + total salary paid
SELECT c.company_name, SUM(e.salary) AS total_salary
FROM company c
LEFT JOIN employee e ON c.company_id = e.company_id
GROUP BY c.company_name;
