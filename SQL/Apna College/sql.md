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

