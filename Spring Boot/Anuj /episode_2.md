# 

## Spring Boot MVC Architecture
Client: Sends HTTP requests (XML/JSON)

Controller: Handles requests, converts data, and calls Service

Service Layer: Contains business logic, talks to Repository

Repository: Provides CRUD operations on Entity (Model)

Entity: Represents database tables

Database: Stores data persistently

## Layered Architecture

Presentation Layer (Controller): Handles user requests, authentication, JSON translation

Business Layer (Service): Business logic, validation, authorization

Persistence Layer (Repository): Database access and storage logic using JPA queries

Database: Actual data storage (SQL)

## @Controller vs @RestController
@Controller
Used to define a web controller that returns views (like JSP, Thymeleaf templates)
Methods usually return view names or use ModelAndView objects
To return data (like JSON), you must add @ResponseBody on methods explicitly

@RestController
Specialized version of @Controller + @ResponseBody
Used for REST APIs. Methods return data (JSON/XML) directly, not views
No need to annotate each method with @ResponseBody

## @PathVariable
Extracts values from URI path (dynamic parts of the URL)
Used when the variable is part of the URL itself

Example:
@GetMapping("/users/{id}")

## @RequestParam
Extracts query parameters or form data from the URL request
Used for key-value pairs in URL query strings or form submissions

Example:
@GetMapping("/search")
public List<User> searchUsers(@RequestParam("name") String name) {
    // URL like /search?name=John
}

## @RequestBody
Binds HTTP request body (usually JSON or XML) to a Java object
Used mainly for POST/PUT requests where the client sends data in the body

Example:
@PostMapping("/users")
public User createUser(@RequestBody User user) {
    // JSON in request body converted to User object
}

## JPA (Java Persistence API)
A specification (interface/standard)
Defines how Java objects should be mapped to database tables
Does NOT implement anything itself
Think: Rules only, no engine

### JPQL (Java Persistence Query Language)
Query language used in JPA
Works on Entity objects, not tables
Similar to SQL but object-oriented

Example:
SELECT u FROM User u WHERE u.age > 25
Think: SQL but for Java objects

### ORM (Object Relational Mapping)
Technique to map:
Java Object ↔ Database Table
Fields ↔ Columns
Converts objects into table rows automatically

### JPA Provider (e.g., Hibernate)
Actual implementation of JPA

Converts:
JPQL → SQL
Objects → Table data

Examples:
Hibernate
EclipseLink
Think: Engine that follows JPA rules

### SQL
Database query language
Works directly with tables

Example:
SELECT * FROM users WHERE age > 25;

### JDBC (Java Database Connectivity)
API used to connect Java to databases
Executes SQL queries
JPA Provider uses JDBC internally

### Database Driver
Database-specific connector

Example:
MySQL Driver
PostgreSQL Driver
JDBC talks to driver → driver talks to DB

### Database (H2 / MySQL / PostgreSQL)
Actual data storage system
H2 = In-memory database (mostly for testing)
MySQL/PostgreSQL = Production databases

## @Entity in JPA 
@Entity is an annotation used in JPA to mark a Java class as a database table

It tells the JPA provider (like Hibernate) :
"This class should be mapped to a table."

## Handling Exceptions in Spring Boot
1. @ExceptionHandler
Used inside a controller
Handles specific exception types
Works only for that controller

@ExceptionHandler(ResourceNotFoundException.class)
public ResponseEntity<String> handleNotFound(ResourceNotFoundException ex) {
    return ResponseEntity.status(HttpStatus.NOT_FOUND)
                         .body(ex.getMessage());
}

Controller-level exception handling

2. @RestControllerAdvice
Used for global exception handling
Applies to all controllers
Cleaner and production-ready approach

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(Exception.class)
    public ResponseEntity<String> handleAll(Exception ex) {
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                             .body("Something went wrong");
    }
}

## How Web Server Works in Spring Boot
Client
 ↓
Embedded Tomcat
 ↓
DispatcherServlet
 ↓
HandlerMapping
 ↓
HandlerAdapter
 ↓
Controller
 ↓
HttpMessageConverter (Object → JSON)
 ↓
DispatcherServlet
 ↓
Client

1. Client Sends Request
Browser / Postman
→ Sends HTTP request

2. Embedded Server (Tomcat)
Spring Boot starts with Embedded Tomcat (by default)

Tomcat:
Receives HTTP request

Creates:
HttpServletRequest
HttpServletResponse
Forwards to DispatcherServlet

3. DispatcherServlet (Front Controller)
Heart of Spring MVC
Acts as:
Router
Dispatcher

It:
Receives request
Asks → HandlerMapping → “Which controller?”
Uses → HandlerAdapter → Call controller method

4. Controller
Controller:
Validates input
Authentication
Calls service layer
Executes business logic
Returns POJO / DTO

Example:
@GetMapping("/hello")
public User getUser() {
    return new User("Rahul", 25);
}

5. HttpMessageConverter
Converts:
Java Object → JSON

Uses:
Jackson (default)

Example:
User → JSON

6. DispatcherServlet Writes Response
Writes JSON into:
HttpServletResponse

7. Client Receives JSON
Browser/Postman gets:
{
  "name": "Rahul",
  "age": 25
}

## JPA
Application Code
   ↓
Spring Data JPA
   ↓
JPA (Specification)
   ↓
Hibernate (Implementation)
   ↓
JDBC
   ↓
Database Driver
   ↓
Database (MySQL/Postgres/H2)

JDBC connects to the database, Hibernate is an ORM that uses JDBC, JPA is a specification implemented by Hibernate, and Spring Data JPA is a higher-level abstraction that simplifies JPA usage

## Entity
Represents a table in database.

Class → Table
Fields → Columns
Object → Row

## Repository
Used to perform DB operations (CRUD)
Spring Data JPA provides JpaRepository
You automatically get:
save()
findById()
findAll()
delete()
pagination
sorting

## Database (DB)
Actual storage system
Examples:
MySQL
PostgreSQL
H2

Spring Boot connects via:
JPA
Hibernate
JDBC
DB Driver

## Flow
Controller
   ↓
Service
   ↓
Repository
   ↓
JPA
   ↓
Hibernate
   ↓
JDBC
   ↓
Database

