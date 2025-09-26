-- 1. Write a SQL statement to insert a record with your own value into the table countries against each column.
-- Here in the following is the structure of the table countries.
-- +--------------+---------------+------+-----+---------+-------+
-- | Field        | Type          | Null | Key | Default | Extra |
-- +--------------+---------------+------+-----+---------+-------+
-- | COUNTRY_ID   | varchar(2)    | YES  |     | NULL    |       |
-- | COUNTRY_NAME | varchar(40)   | YES  |     | NULL    |       |
-- | REGION_ID    | decimal(10,0) | YES  |     | NULL    |       |
-- +--------------+---------------+------+-----+---------+-------+								



create database insert1;
use insert1;


create table countries(
COUNTRY_ID varchar(2) default null,
COUNTRY_NAME varchar(40) default null,
REGION_ID decimal(10,0) default null 
);

insert into countries values(1,"om",416012);




-- 2. Write a SQL statement to insert one row into the table countries against the column country_id and country_name.
-- Here in the following is the structure of the table countries.
-- +--------------+---------------+------+-----+---------+-------+
-- | Field        | Type          | Null | Key | Default | Extra |
-- +--------------+---------------+------+-----+---------+-------+
-- | COUNTRY_ID   | varchar(2)    | YES  |     | NULL    |       |
-- | COUNTRY_NAME | varchar(40)   | YES  |     | NULL    |       |
-- | REGION_ID    | decimal(10,0) | YES  |     | NULL    |       |
-- +--------------+---------------+------+-----+---------+-------+	


create table countries1(

country_id varchar(2) default null,
country_name varchar(40) default null,
region_id decimal(10,0) default null
);

insert into countries values("om","ind",10);


-- 3. Write a SQL statement to create duplicate of countries table named country_new with all structure and data.
-- Here in the following is the structure of the table countries.
-- +--------------+---------------+------+-----+---------+-------+
-- | Field        | Type          | Null | Key | Default | Extra |
-- +--------------+---------------+------+-----+---------+-------+
-- | COUNTRY_ID   | varchar(2)    | YES  |     | NULL    |       |
-- | COUNTRY_NAME | varchar(40)   | YES  |     | NULL    |       |
-- | REGION_ID    | decimal(10,0) | YES  |     | NULL    |       |
-- +--------------+---------------+------+-----+---------+-------+	



create table country_name(

country_id varchar(2) null default null,
country_name varchar(40) null default null,
region_id decimal(10,0) null default null
);

insert into country_name values("om","ind",10);




-- 4. Write a SQL statement to insert NULL values against the region_id column for a row of countries table.


insert into country_name values ("om","ind",null);

-- 5. Write a SQL statement to insert 3 rows by a single insert statement.

insert into country_name values ("om","ind",10),("jn","ndc",20),("jn","hdbb",30),("da","dlnd",40);



-- 6. Write a SQL statement insert rows from country_new table to countries table.
-- Here are the rows for the country_new table. Assume that the country's table is empty.
-- +------------+--------------+-----------+
-- | COUNTRY_ID | COUNTRY_NAME | REGION_ID |
-- +------------+--------------+-----------+
-- | C0001      | India        |      1001 |
-- | C0002      | USA          |      1007 |
-- | C0003      | UK           |      1003 |
-- +------------+--------------+-----------+


create table country_new(
country_id varchar(30) ,
country_name varchar(40),
region_id int
);
insert into country_new values ("C0001","india",1001),("C0002","indi",1007),("C0003","ind",1003);


-- 7. Write a SQL statement to insert one row in jobs table to ensure that no duplicate value will be entered in the job_id column.

use hr;
select * from jobs;
desc jobs;
insert into jobs values ("te123","teacher",35000,50000);

-- 8. Write a SQL statement to insert one row in jobs table to ensure that no duplicate value will be entered in the job_id column.

insert into jobs values ("te12","tea",3500,5000);



-- 9. Write a SQL statement to insert a record into 
-- the table countries to ensure that, a country_id and region_id combination will be entered once in the table.
desc countries;
insert into countries values("ab","abcd",1234);


-- 10. Write a SQL statement to insert rows into the table countries in 
-- which the value of country_id column will be unique and auto incremented.
 

insert into countries values("abc","abcde",12345);



-- 11. Write a SQL statement to insert records into the table countries to ensure that the 
-- country_id column will not contain any duplicate data and this will be automatically 
-- incremented and the column country_name will be filled up by 'N/A' if no value assigned 
-- for that column.

ALTER TABLE countries
MODIFY country_id INT AUTO_INCREMENT PRIMARY KEY;

ALTER TABLE countries
MODIFY country_name VARCHAR(40) DEFAULT 'N/A';

INSERT INTO countries (region_id)
VALUES (3);  -- country_name will be 'N/A', country_id auto-generated

INSERT INTO countries (country_name, region_id)
VALUES ('India', 1);





INSERT INTO job_history (employee_id, start_date, end_date, job_id, department_id)
SELECT employee_id, start_date, end_date, job_id, department_id
FROM temp_job_history
WHERE EXISTS (
  SELECT 1 FROM jobs WHERE jobs.job_id = temp_job_history.job_id
);

-- 13. Write a SQL statement to insert rows into the table employees in which a set of columns department_id 
-- and manager_id contains a unique value and that combined values must have existed into the table departments.

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary, department_id, manager_id)
SELECT e.employee_id, e.first_name, e.last_name, e.email, e.hire_date, e.job_id, e.salary, e.department_id, e.manager_id
FROM temp_employees e
WHERE EXISTS (
  SELECT 1
  FROM departments d
  WHERE d.department_id = e.department_id
    AND d.manager_id = e.manager_id
);


-- 14. Write a SQL statement to insert rows into the table employees 
-- in which a set of columns department_id and job_id contains the values 
-- which must have exists into the table departments and jobs.

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary, department_id)
SELECT e.employee_id, e.first_name, e.last_name, e.email, e.hire_date, e.job_id, e.salary, e.department_id
FROM temp_employees e
WHERE EXISTS (
    SELECT 1 FROM departments d WHERE d.department_id = e.department_id
)
AND EXISTS (
    SELECT 1 FROM jobs j WHERE j.job_id = e.job_id
);










































































































