CREATE DATABASE college;

USE college;

CREATE TABLE teacher (
	id INT,
    name VARCHAR(50),
    subject VARCHAR(50),
    salary INT,
    age INT,
    PRIMARY KEY (ID)
);

INSERT INTO teacher 
(id, name, subject, salary, age)
VALUES 
    (101, 'ajay', 'math', 50000, 20),
    (102, 'bharat', 'english', 60000, 21),
    (103, 'chetan', 'chemistry', 60000, 20),
    (104, 'divya', 'physics', 75000, 24);
INSERT INTO teacher 
(id, name, subject, salary)
VALUES 
    (105, 'afridi', 'computer', 60000),
    (106, 'abuzar', 'pashto', 80000);
INSERT INTO teacher 
(id, name, subject, salary, age)
VALUES 
    (107, 'israr', 'web', 50000, 21),
    (108, 'ahmad', 'Bio', 60000, 20);

-- TRUNCATE TABLE teacher;
SELECT * FROM teacher
ORDER BY age DESC; -- default sorting is ASC

SELECT * FROM teacher
LIMIT 3;

SELECT name, salary FROM teacher
WHERE salary > 55000; -- access the dat of those tuples  whom fullfil this condition

SELECT name, age, salary FROM teacher
WHERE age NOT IN (32, 34, 26, 20) -- AND, OR, BETWEEN, IN and NOT
LIMIT 1;  

SELECT COUNT(*) FROM teacher; -- Counts both non-NULL and NULL values of all rows.
SELECT COUNT(age) FROM teacher; -- Counts only non-NULL values in the specified column.
SELECT COUNT(age) FROM teacher -- Counts counts of row where the "where clause" condition fit/true.
WHERE age > 25;
SELECT MAX(SALARY) FROM teacher;
SELECT MIN(SALARY) FROM teacher;
SELECT SUM(SALARY) FROM teacher;
SELECT AVG(SALARY) FROM teacher;

SELECT salary, COUNT(salary) FROM teacher -- we generally use aggregate function with 'group by clause'
GROUP BY salary; -- groups rows with matching values in specified columns into summary rows

SELECT salary, MAX(age) FROM teacher -- we generally use aggregate function with 'group by clause'
GROUP BY salary
HAVING MAX(age) > 20;
-- 'where clause' apply conditin on rows (before grouping) while 'Having clause' apply condtions on Groups (After Grouping). plus 'having clause' treat entire groups as an individual unit/entity.

UPDATE teacher
SET salary = salary - 10000
WHERE age = 24;
SET SQL_SAFE_UPDATES = 0;

DELETE FROM teacher -- Delet existing row
WHERE age IS NULL;

ALTER TABLE teacher
ADD COLUMN employee_tenure_years INT DEFAULT 0;

ALTER TABLE teacher
DROP age;

ALTER TABLE teacher
ADD COLUMN age INT DEFAULT 18;

ALTER TABLE teacher
RENAME TO ustad;
SELECT * FROM ustad;
ALTER TABLE ustad 
RENAME TO teacher;

ALTER TABLE teacher 
CHANGE COLUMN employee_tenure_years serviceYears VARCHAR(10) DEFAULT '0'; -- rename cloumn

ALTER TABLE teacher
MODIFY serviceYears INT DEFAULT 0; -- change column's constraint

SELECT * FROM teacher;

TRUNCATE TABLE teacher; -- delete whole data of the table


DROP TABLE teacher;