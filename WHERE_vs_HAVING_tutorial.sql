-- HAVING vs WHERE 

# gives error because aggregate function avg(age) works after grouping buut we are filtering it using where before grouping
SELECT gender, AVG(age)
FROM parks_and_recreation.employee_demographics
WHERE AVG(age)> 40
GROUP BY gender
;

SELECT gender, AVG(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender
HAVING AVG(age) >40
;

SELECT occupation, AVG(salary)
FROM parks_and_recreation.employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) >75000
;