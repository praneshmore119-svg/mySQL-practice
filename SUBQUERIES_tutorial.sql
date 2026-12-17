-- Subqueries 

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE employee_id IN 
				(SELECT employee_id -- this whole block is an operand and it can retun only one column
					FROM parks_and_recreation.employee_salary
                    WHERE dept_id =1)
;

SELECT first_name, salary,  AVG(salary)
FROM parks_and_recreation.employee_salary
GROUP BY first_name, salary; 
# instead of this which gives results not as expected

SELECT first_name, salary,  
(SELECT AVG(salary)
FROM parks_and_recreation.employee_salary)
FROM parks_and_recreation.employee_salary;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age) -- cant do aggregate function without group by
FROM parks_and_recreation.employee_demographics
GROUP BY gender;
#instead of above this:
SELECT *
FROM
(SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age) -- cant do aggregate function without group by
FROM parks_and_recreation.employee_demographics
GROUP BY gender) AS agg_table -- without this agg_table it is going to give an error as every derived table must hvae its own alias
; 

SELECT gender,  AVG(`MAX(age)`)
FROM
(SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age) -- cant do aggregate function without group by
FROM parks_and_recreation.employee_demographics
GROUP BY gender) AS agg_table -- without this agg_table it is going to give an error as every derived table must hvae its own alias
GROUP BY gender
; -- this is what we can do now