-- Joins

SELECT *
FROM parks_and_recreation.employee_demographics;

SELECT *
FROM parks_andrecreation.employee_salary;

SELECT *
FROM parks_and_recreation.employee_demographics
# by default join represents inner join
JOIN employee_salary
# on keyword helps us to identify based on which column we are performing joins
	ON employee_id = employee_id -- ambiguous becoz it dont know which emp_id is of which table
;

SELECT *
FROM parks_and_recreation.employee_demographics
JOIN employee_salary
	ON employee_demographics.employee_id = employee_salary.employee_id 
;

SELECT employee_id, age, occupation -- ambiguous as it was previously
FROM parks_and_recreation.employee_demographics AS dm
JOIN employee_salary AS sal
	ON employee_demographics.employee_id = employee_salary.employee_id 
;
# solution
SELECT dm.employee_id, age, occupation 
FROM parks_and_recreation.employee_demographics AS dm
JOIN employee_salary AS sal
	ON dm.employee_id = sal.employee_id 
;

-- outer JOINS
# left join takes everything from left
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
LEFT JOIN employee_salary AS sal -- LEFT OUTER JOIN is similar to LEFT JOIN
	ON dm.employee_id = sal.employee_id 
;

# right join takes everything from right table
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
RIGHT JOIN employee_salary AS sal 
	ON dm.employee_id = sal.employee_id 
;

-- self join
SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id =emp2.employee_id
;

SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1=emp2.employee_id
;

-- joining multiple table
SELECT *
FROM parks_and_recreation.employee_demographics AS dm
JOIN employee_salary AS sal
	ON dm.employee_id = sal.employee_id 
JOIN parks_departments AS pd
	ON sal.dept_id =pd.department_id
;

SELECT *
FROM parks_departments;