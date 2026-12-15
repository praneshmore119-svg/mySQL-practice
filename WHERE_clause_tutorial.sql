-- WHERE Clause
SELECT *
FROM parks_and_recreation.employee_salary
WHERE first_name = 'leslie'
;

-- AND OR NOT -- Logiical operators
SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary > 50000
;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE birth_date > '1985-01-01'
AND gender ='male'
;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE (first_name ='leslie' AND age =44) OR age>55
;

-- LIKE STATEMENT
-- % and _
SELECT *
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE '%a'
;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a%'
;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a__'
;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a__%'
;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE birth_date LIKE '1989%'
;