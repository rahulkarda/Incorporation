# SQL - Complete Course in 3 Hours 

## What is Database  
A database is a structured collection of data stored electronically
It helps in storing large amounts of data efficiently and allows fast retrieval and modification

## What is DBMS  
DBMS stands for Database Management System
It is software that helps users create, store, manage, and retrieve data from databases in an organized and secure way. 
DBMS acts as an interface between the user and the database, ensuring data consistency, security, and efficient access
Examples:
MySQL, PostgreSQL, Oracle, SQL Server, MongoDB  

## Introduction to SQL  
SQL stands for Structured Query Language
It is used to interact with relational databases by performing operations like fetching, inserting, updating, and deleting data

## Types of Databases  
Databases are mainly classified into Relational databases (MySQL, PostgreSQL, Oracle) and NoSQL databases (MongoDB, Redis, Cassandra) based on how data is stored and accessed

## Installation of MySQL  
MySQL server is installed and configured on the system to start creating and managing databases using SQL commands 
MySQL Community Server - Free, open-source MySQL database for creating, storing, and managing data. 
MySQL Workbench - GUI tool to write queries, design tables, and manage MySQL databases visually

## Database Structure  
A database consists of tables 
Each table contains rows (records) and columns (fields), which together represent structured data

## What is Table  
A table is a collection of related data organized in rows and columns
Each row represents one record, and each column represents a specific attribute

## Creating Our First Database  
CREATE DATABASE db_name;
DROP DATABASE db_name;
USE db_name;

CREATE TABLE table_name (
    column1 datatype [constraints],
    column2 datatype [constraints],
    ...
);

INSERT INTO table_name (column1, column2, ...)
VALUES (value1, value2, ...);

SELECT * FROM table_name;

## SQL Datatypes  
SQL datatypes define what type of value a column can store such as 
- INT / BIGINT – Integer numbers  
- DECIMAL / FLOAT / DOUBLE – Decimal or floating-point numbers  
- CHAR(n) – Fixed-length text  
- VARCHAR(n) – Variable-length text  
- TEXT / LONGTEXT – Large text  
- DATE – Stores date (YYYY-MM-DD)  
- DATETIME / TIMESTAMP – Date and time  
- TIME – Time only  
- BOOLEAN / TINYINT(1) – True or false  
- BLOB / LONGBLOB – Binary data (images, files)  

Signed vs Unsigned in MySQL  
- By default, numeric columns (INT, BIGINT, etc.) are signed, meaning they can store positive and negative values
- Using UNSIGNED allows the column to store only positive values, effectively doubling the maximum positive range

## Types of SQL Commands  
SQL commands are grouped into:  
- DDL (Data Definition Language) – CREATE, ALTER, DROP  
- DML (Data Manipulation Language) – INSERT, UPDATE, DELETE  
- DQL (Data Query Language) – SELECT  
- TCL (Transaction Control Language) / DCL (Data Control Language) – COMMIT, ROLLBACK, GRANT

## ## Database Related Queries

- CREATE DATABASE db_name;  
  Creates a new database with the given name

- CREATE DATABASE IF NOT EXISTS db_name;  
  Creates a new database only if it does not already exist
  Example: CREATE DATABASE IF NOT EXISTS college;

- DROP DATABASE db_name;  
  Deletes the specified database permanently

- DROP TABLE table_name;  
  Deletes the specified table permanently

- DROP DATABASE IF EXISTS db_name;  
  Deletes the database only if it exists, avoiding errors

- SHOW DATABASES;  
  Lists all databases present on the server

- SHOW TABLES;  
  Lists all tables in the currently selected database

## Table related Queries

### Create
CREATE TABLE table_name (
    column_name1 datatype constraint,
    column_name2 datatype constraint,
);

### Insert
INSERT INTO table_name (column1, column2)
VALUES (value1, value2)

### Select
SELECT column1, column2 FROM table_name
SELECT * FROM table_name

### Update
UPDATE table_name
SET column1 = value1
WHERE condition

### Delete
DELETE FROM table_name
WHERE condition

### Drop Table
DROP TABLE table_name

## Keys in MySQL
1. Primary Key
Uniquely identifies each record in a table
Does not allow NULL values
Only one primary key per table
PRIMARY KEY (column_name)

2. Foreign Key
Creates relationship between two tables
Ensures referential integrity
Can have duplicate and NULL values
FOREIGN KEY (column_name) REFERENCES table_name(column_name)

3. Unique Key
Ensures all values in a column are different
Allows one NULL value
UNIQUE (column_name)

4. Composite Key
Primary key made using multiple columns
PRIMARY KEY (column1, column2)

5. Candidate Key
All possible columns that can uniquely identify a row
One candidate key becomes primary key

6. Alternate Key
Candidate keys not chosen as primary key

7. Super Key
Set of columns that can uniquely identify a row

8. Index Key
Improves search performance

CREATE INDEX index_name ON table_name(column_name)

9. Full Text Key

Used for text search on large text columns
FULLTEXT (column_name)

## Constraints in MySQL
Rules applied on table columns to ensure data accuracy consistency and integrity

1. NOT NULL
Ensures column cannot have NULL value
column_name datatype NOT NULL

2. UNIQUE
Ensures all values in a column are different
UNIQUE (column_name)

3. PRIMARY KEY
Uniquely identifies each row in a table
Combination of NOT NULL and UNIQUE
PRIMARY KEY (column_name)

4. Composite Primary Key
A primary key created using two or more columns to uniquely identify each record
PRIMARY KEY (column1, column2)

5. FOREIGN KEY
Maintains relationship between two tables
FOREIGN KEY (column_name) REFERENCES table_name(column_name)

6. CHECK
Validates values based on a condition
CHECK (condition)

7. DEFAULT
Assigns default value when no value is provided
column_name datatype DEFAULT value

8. AUTO_INCREMENT
Automatically increases numeric value for each new record
column_name INT AUTO_INCREMENT

9. COMPOSITE CONSTRAINT
Constraint applied on multiple columns
PRIMARY KEY (column1, column2)

10. INDEX
Improves query performance
CREATE INDEX index_name ON table_name(column_name)

## SELECT in MySQL
Used to retrieve data from one or more tables

1. Basic Select
Returns all rows and columns
SELECT * FROM table_name

2. Select Specific Columns
Returns only selected columns
SELECT column1, column2 FROM table_name

3. WHERE Clause
Filters records based on condition
SELECT * FROM table_name WHERE condition

4. AND OR NOT
Used to combine conditions
SELECT * FROM table_name WHERE condition1 AND condition2
SELECT * FROM table_name WHERE condition1 OR condition2
SELECT * FROM table_name WHERE NOT condition

5. DISTINCT
Removes duplicate values
SELECT DISTINCT column_name FROM table_name

6. ORDER BY
Sorts result in ascending or descending order
SELECT * FROM table_name ORDER BY column_name ASC
SELECT * FROM table_name ORDER BY column_name DESC

7. LIMIT
Restricts number of records returned
SELECT * FROM table_name LIMIT number

8. LIKE
Used for pattern matching
SELECT * FROM table_name WHERE column_name LIKE pattern

9. IN
Matches multiple values
SELECT * FROM table_name WHERE column_name IN (value1, value2)

10. BETWEEN
Selects values within a range
SELECT * FROM table_name WHERE column_name BETWEEN value1 AND value2

11. IS NULL
Checks for NULL values
SELECT * FROM table_name WHERE column_name IS NULL

12. GROUP BY
Groups rows with same values
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name

13. HAVING
Filters grouped data
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition

14. Aggregate Functions
Used for calculations
COUNT()
SUM()
AVG()
MIN()
MAX()

## Operators for WHERE Clause in MySQL

### Comparison Operators
=  
!=  
>  
<  
>=  
<=  

### Logical Operators
AND  
OR  
NOT  

### Special Operators
IN  
NOT IN  
BETWEEN  
LIKE  
NOT LIKE  
IS NULL  
IS NOT NULL  

### Arithmetic Operators
+  
-  
*  
/

## SQL Query – General Order (Syntax Order)

SELECT column(s)
FROM table_name
WHERE condition
GROUP BY column(s)
HAVING condition
ORDER BY column(s) ASC;

WHERE → filters rows before grouping
GROUP BY → groups rows
HAVING → filters groups (used with aggregates)
ORDER BY → sorts final result

WHERE filters rows, HAVING filters groups

## Table Related Queries in MySQL

### Update Data (existing rows)
UPDATE table_name
SET column1 = value1,
    column2 = value2
WHERE condition

## Delete Data (existing rows)
DELETE FROM table_name
WHERE condition;

### Create Table
CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype constraint
)

### Show Tables
SHOW TABLES

### Describe Table
DESC table_name

### Rename Table
RENAME TABLE old_name TO new_name

### Truncate Table
TRUNCATE TABLE table_name

### Drop Table
DROP TABLE table_name

### Add Column
ALTER TABLE table_name ADD column_name datatype

### Modify Column
ALTER TABLE table_name MODIFY column_name datatype

### Rename Column
ALTER TABLE table_name RENAME COLUMN old_name TO new_name

### Drop Column
ALTER TABLE table_name DROP column_name

### Add Primary Key
ALTER TABLE table_name ADD PRIMARY KEY (column_name)

### Add Foreign Key
ALTER TABLE table_name ADD FOREIGN KEY (column_name) REFERENCES table_name(column_name)

### Remove Primary Key
ALTER TABLE table_name DROP PRIMARY KEY

### Show Table Structure
SHOW COLUMNS FROM table_name

## Safe Mode in MySQL
MySQL Safe Update Mode allows UPDATE/DELETE only when the WHERE clause uses a key column; otherwise, the query is blocked

### Check Safe Mode Status
SELECT @@SQL_SAFE_UPDATES

### Disable Safe Mode Temporarily
SET SQL_SAFE_UPDATES = 0

### Enable Safe Mode Again
SET SQL_SAFE_UPDATES = 1

## Foreign Key
A foreign key is a column (or set of columns) in a child table that references the primary key of another (parent) table

Purpose
Maintains referential integrity
Prevents invalid data in child table

FOREIGN KEY (child_column)
REFERENCES parent_table(parent_column)

### Cascading
Cascading defines what happens to child table rows when the parent row is updated or deleted

### Types of Cascading Actions
| Action                   | Meaning                                       |
| ------------------------ | --------------------------------------------- |
| `ON DELETE CASCADE`      | Deletes child rows when parent row is deleted |
| `ON UPDATE CASCADE`      | Updates child rows when parent key is updated |
| `SET NULL`               | Sets foreign key in child to `NULL`           |
| `RESTRICT` / `NO ACTION` | Prevents delete/update if child exists        |

## Table related queries
ALTER TABLE (to change the schema)
Used to modify the structure of an existing table

1. ADD (add column / constraint)
ALTER TABLE table_name
ADD column_name datatype;

Example
ALTER TABLE employees
ADD age INT;

Add constraint:
ALTER TABLE employees
ADD CONSTRAINT fk_dept
FOREIGN KEY (dept_id) REFERENCES departments(dept_id);

2. DROP (remove column / constraint)
ALTER TABLE table_name
DROP column_name;

Example
ALTER TABLE employees
DROP age;

Drop constraint:
ALTER TABLE employees
DROP FOREIGN KEY fk_dept;

3. RENAME (rename table / column)
Rename table
ALTER TABLE old_table_name
RENAME TO new_table_name;

Example
ALTER TABLE employees
RENAME TO staff;

Rename column (MySQL 8+)
ALTER TABLE table_name
RENAME COLUMN old_name TO new_name;

Example
ALTER TABLE employees
RENAME COLUMN emp_name TO employee_name;

## Joins in SQL
Used to combine data from two or more tables based on related columns  

### Inner Join
Returns only matching records  

SELECT columns  
FROM table1  
INNER JOIN table2 ON condition  

### Outer Join
#### Left Join
Returns all records from left table and matching from right table  

SELECT columns  
FROM table1  
LEFT JOIN table2 ON condition  

#### Right Join
Returns all records from right table and matching from left table  

SELECT columns  
FROM table1  
RIGHT JOIN table2 ON condition  

#### Full Join
Returns all records when there is a match in either table  
In MySQL, FULL JOIN (or FULL OUTER JOIN) is not supported directly

SELECT columns
FROM table1
LEFT JOIN table2 ON condition

UNION

SELECT columns
FROM table1
RIGHT JOIN table2 ON condition

### Cross Join
Returns Cartesian product of both tables  

SELECT columns  
FROM table1  
CROSS JOIN table2  

### Self Join
Table joined with itself  

SELECT a.columns, b.columns  
FROM table_name a  
JOIN table_name b ON condition  

### Left Exclusive Join
Returns rows only in left table A but not in right table B

SELECT *
FROM student AS a
LEFT JOIN course AS b
ON a.id = b.id
WHERE b.id IS NULL

### Right Exclusive Join
Returns rows only in right table B but not in left table A

SELECT *
FROM student AS a
RIGHT JOIN course AS b
ON a.id = b.id
WHERE a.id IS NULL

### Full Exclusive Join in MySQL
Full exclusive join returns records that exist only in one table and not in both

Since MySQL does not support FULL JOIN directly, we use UNION

SQL Query
SELECT *
FROM student AS a
LEFT JOIN course AS b
ON a.id = b.id
WHERE b.id IS NULL

UNION

SELECT *
FROM student AS a
RIGHT JOIN course AS b
ON a.id = b.id
WHERE a.id IS NULL

## Alias in SQL
Alias is used to give a temporary name to a table or column for better readability  

### Column Alias

SELECT column_name AS alias_name  
FROM table_name  

### Table Alias

SELECT columns  
FROM table_name AS alias_name  

### Without AS Keyword

SELECT column_name alias_name  
FROM table_name alias_name  

### Usage in Join

SELECT columns  
FROM table1 t1  
JOIN table2 t2 ON condition  

Alias exists only during query execution  
Does not change original table or column name  

## UNION in SQL
UNION is used to combine results of two or more SELECT queries into one result set

Rules:
Number of columns must be same
Datatypes must be compatible
Column order must be same
UNION removes duplicate rows

Syntax:
SELECT columns FROM table1
UNION
SELECT columns FROM table2

UNION ALL
Keeps duplicate rows

Syntax:
SELECT columns FROM table1
UNION ALL
SELECT columns FROM table2

## SQL Subqueries (Inner query, Nested query)
Subquery is a query inside another SQL query  
It is used to pass result of one query into another query  
It involves two select statements

### Subquery Syntax
SELECT column(s)  
FROM table_name  
WHERE column_name operator (subquery)  

### Subquery Example

#### Find average marks
SELECT AVG(marks)  
FROM student  

#### Fetch students scoring above a value
SELECT name, marks  
FROM student  
WHERE marks > 87.6667  

#### Fetch students scoring above average using subquery
SELECT name, marks  
FROM student  
WHERE marks > (SELECT AVG(marks) FROM student)  

### Types of Subqueries

1. Single Row Subquery  
Returns only one row  

2. Multiple Row Subquery  
Returns multiple rows  

3. Multiple Column Subquery  
Returns more than one column  

4. Correlated Subquery  
Depends on outer query  

5. Nested Subquery  
Subquery inside another subquery  

### Subquery in SELECT Clause
SELECT column_name,  
       (SELECT column_name FROM table_name)  
FROM table_name  

### Subquery in FROM Clause
SELECT columns  
FROM (SELECT columns FROM table_name) AS alias_name 

### Subquery in WHERE Clause
SELECT columns  
FROM table_name  
WHERE column_name = (SELECT column_name FROM table_name)  

### Subquery with IN
SELECT columns  
FROM table_name  
WHERE column_name IN (SELECT column_name FROM table_name)  

### Subquery with EXISTS
SELECT columns  
FROM table_name  
WHERE EXISTS (SELECT column_name FROM table_name)  

### Important Points
Subquery must be inside parentheses  
Inner query runs first  
Result is passed to outer query  

## ## MySQL Views
View is a virtual table created using SELECT query  
It does not store data physically  
It stores only query definition  
A view always shows up to date data  
The database engine recreates the view every time a user queries it
View is virtual, data is real
Update on view → update on real table

### Create View
CREATE VIEW view_name AS  
SELECT columns  
FROM table_name  
WHERE condition  

### Select from View
SELECT *  
FROM view_name  

### Update View
CREATE OR REPLACE VIEW view_name AS  
SELECT columns  
FROM table_name  
WHERE condition  

### Drop View
DROP VIEW view_name  
DROP VIEW IF EXISTS view_name  

#### Note
Dropping a view does not affect base tables  
Only the view definition is removed  

### Advantages
Simplifies complex queries  
Improves security by hiding columns  
Provides reusable query logic  
Acts like a table for SELECT  

### Limitations
View does not store data  
Performance depends on base table  
Some views are not updatable  

### Updatable View Conditions
Single table used  
No GROUP BY  
No DISTINCT  
No aggregate functions  
No subquery  

### Materialized View
Not supported directly in MySQL  
Can be simulated using table and refresh logic 