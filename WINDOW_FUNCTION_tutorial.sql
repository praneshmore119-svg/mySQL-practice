-- window functions

SELECT gender, AVG(salary) AS avg_salary
FROM parks_and_recreation.employee_demographics AS dm
JOIN parks_and_recreation.employee_salary AS sal
	ON dm.employee_id =sal.employee_id
GROUP BY gender;


SELECT gender, dm.first_name, dm.last_name, 
AVG(salary) OVER( PARTITION BY gender) -- independent of above statements whereas in group by it would be affected as we have to group it with first namr, last name and gender
FROM parks_and_recreation.employee_demographics AS dm
JOIN parks_and_recreation.employee_salary AS sal
	ON dm.employee_id =sal.employee_id;
    
SELECT gender, dm.first_name, dm.last_name, salary,
SUM(salary) OVER( PARTITION BY gender ORDER BY dm.employee_id) AS rolling_total
FROM parks_and_recreation.employee_demographics AS dm
JOIN parks_and_recreation.employee_salary AS sal
	ON dm.employee_id =sal.employee_id;
    
SELECT gender, dm.first_name, dm.last_name, salary,
ROW_NUMBER() OVER( PARTITION BY gender ORDER BY salary DESC) AS row_num,
RANK() OVER( PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER( PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num
FROM parks_and_recreation.employee_demographics AS dm
JOIN parks_and_recreation.employee_salary AS sal
	ON dm.employee_id =sal.employee_id;