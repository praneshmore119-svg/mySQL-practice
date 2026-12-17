-- UNIONS

SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION -- by default it is union distinct
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary;

SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION ALL -- all results from both table
SELECT first_name, last_name
FROM parks_and_recreation.employee_salary;

SELECT first_name, last_name, 'old man' AS label
FROM parks_and_recreation.employee_demographics
WHERE age>40 AND gender ='Male'
UNION
SELECT first_name, last_name, 'old lady' AS label
FROM parks_and_recreation.employee_demographics
WHERE age>40 AND gender ='Female'
UNION
SELECT first_name, last_name, 'highly_paid' AS label
FROM parks_and_recreation.employee_salary
WHERE salary >70000;