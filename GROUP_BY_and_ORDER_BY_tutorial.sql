-- GROUP BY

SELECT gender
FROM parks_and_recreation.employee_demographics
GROUP BY gender
;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender
;

SELECT occupation, salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation, salary
;

-- ORDER BY
SELECT *
FROM parks_and_recreation.employee_demographics
#by default it is in ascending order
ORDER BY first_name;
;

SELECT *
FROM parks_and_recreation.employee_demographics
#descending order: 
ORDER BY first_name DESC;
;

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY gender, age
;

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY gender, age DESC
;

SELECT *
FROM parks_and_recreation.employee_demographics
#this is useless because age has all unique values
ORDER BY age, gender
;