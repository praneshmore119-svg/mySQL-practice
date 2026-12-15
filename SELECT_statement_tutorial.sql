#SELECT *
#FROM employee_demographics; this also works but not a good way

#correct way to represent when you'll be having multiple DB:
SELECT *
FROM parks_and_recreation.employee_demographics; 

SELECT first_name, 
last_name, 
age,
#it creat's a new coloumn age+10 with values age+10:
age+10
FROM parks_and_recreation.employee_demographics; 

SELECT DISTINCT gender
FROM parks_and_recreation.employee_demographics;

SELECT DISTINCT first_name, gender
FROM parks_and_recreation.employee_demographics;