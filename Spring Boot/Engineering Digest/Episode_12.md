# Understanding ORM, JPA, and Spring Data JPA

## Introduction
Modern applications need an easy way to store, retrieve, and manage data. Instead of writing raw SQL or database-specific code, frameworks like ORM, JPA, Spring Data JPA, and MongoDB help developers work with databases in a simpler and more maintainable way

## ORM (Object Relational Mapping)
ORM is a technique that maps Java objects to database tables
Classes represent tables, objects represent rows, and fields represent columns
It removes the need to write most SQL queries manually

Example idea
Java Object → Database Row

Example:
ORM connects Java classes with database tables
If you have a Java class User and a database table users, ORM tools like Hibernate automatically map
class fields → table columns
object → table row

Because of this mapping, you can
insert data using Java objects
update data using Java objects
fetch data as Java objects
delete data easily
without writing SQL for every operatio

## JPA (Java Persistence API)
JPA is a Java standard specification for ORM
It defines rules and annotations for mapping Java objects to relational databases
JPA itself is not an implementation

Popular implementations
Hibernate
EclipseLink
Spring Data JPA

### Spring Data JPA is built on top of JPA
It reduces boilerplate code by providing ready-made repository methods
You can perform CRUD operations without writing SQL or JPQL
Spring Data JPA is not a JPA implementation.
It is built on top of JPA and only provides easier ways to use JPA
It still needs a JPA provider like Hibernate, EclipseLink to actually talk to the database

Example
findById()
save()
delete()

### MongoDB
MongoDB is a NoSQL, document-based database.
It stores data in JSON-like documents instead of tables and rows.
It is schema-flexible and highly scalable.

Best for
Large scale apps
Flexible data structure
High performance

## Why JPA is not used with MongoDB
JPA is designed for relational databases like
MySQL
PostgreSQL
Oracle

These databases store data in
tables
rows
columns
fixed schema

MongoDB is a NoSQL document database
It stores data as
collections
documents (JSON-like)
flexible or schema-less structure
Because their data models are completely different,
JPA cannot work with MongoDB.

So
JPA → SQL databases
MongoDB → Uses its own drivers or Spring Data MongoDB

### What to use instead
For MongoDB in Spring Boot
Use Spring Data MongoDB, not JPA

<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-mongodb</artifactId>
</dependency>

## Most used query ways in Spring Data
1. Query Method DSL (Most common)
Auto-generated queries from method names

Example (JPA or Mongo)
findByName(String name)
findByAgeGreaterThan(int age)
findByEmailAndStatus(String email, String status)

No SQL or JSON needed
Best for simple queries

2. @Query Annotation
Custom query when method name is not enough
@Query("select u from User u where u.age > 25")
Mongo version uses JSON style query

3. Criteria API
Used for dynamic queries at runtime
Programmatic and flexible
Mostly used in complex filtering scenarios

