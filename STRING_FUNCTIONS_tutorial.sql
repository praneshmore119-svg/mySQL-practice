-- String Function

SELECT LENGTH('skyfall');

SELECT first_name, LENGTH(first_name) -- finds length of string
FROM parks_and_recreation.employee_demographics
ORDER BY 2;

SELECT UPPER('sky'); -- converted to upper case
SELECT LOWER('SKY'); -- converted to lower case

SELECT TRIM('        sky        '); -- trim's the spaces
SELECT LTRIM('        sky                ');  -- trims left spaces
SELECT RTRIM('        sky                '); -- trims right spcaes

SELECT first_name, 
LEFT(first_name, 4),  -- substring made up of 4 char from left
RIGHT(first_name, 4),
SUBSTRING(first_name,3,2) -- substring starting from 3rd char till next 2 char
FROM parks_and_recreation.employee_demographics;

SELECT first_name, REPLACE(first_name, 'a', 'z') -- replaces small a with small z
FROM parks_and_recreation.employee_demographics;

SELECT LOCATE('x', 'Alexander'); -- returns position of char in string

SELECT first_name, last_name,
CONCAT(first_name,'  ', last_name) -- combines 2 columns
FROM parks_and_recreation.employee_demographics;