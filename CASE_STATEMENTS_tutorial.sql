-- CASE STATEMENT

SELECT first_name, 
last_name,
CASE 
	WHEN age<= 30 THEN 'Young'
    WHEN age BETWEEN 31 AND 50 THEN 'old'
    WHEN age>=50 THEN "on death door"
END AS age_bracket
FROM parks_and_recreation.employee_demographics;

-- pay increase and bonus eg question
-- <50000 =5%
-- >50000 =7%
-- Finance =10% bonus

SELECT first_name, last_name, salary,
CASE
	WHEN salary< 50000 THEN salary*1.05
    WHEN salary> 50000 THEN salary*1.07
END AS new_salary,
CASE
	WHEN dept_id = 6 THEN salary*0.10
END AS bonus
FROM parks_and_recreation.employee_salary;

SELECT *
FROM parks_and_recreation.employee_salary;
SELECT *
FROM parks_departments;
