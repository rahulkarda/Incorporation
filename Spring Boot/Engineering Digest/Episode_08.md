# Creating REST API using Spring Boot

## What is an API
API means:
Application Programming Interface
It allows one software to talk to another software

Example:
Frontend app → Backend API → Database

## What is REST
REST means:
Representational State Transfer
It is an architecture style for designing APIs using HTTP

REST uses simple web concepts:
URLs
HTTP methods
JSON data

## What is a REST API
A REST API is an API that follows REST rules
It allows clients to:
Get data
Send data
Update data
Delete data
using HTTP methods

REST API Example
URL:
/users

| Method | Meaning     |
| ------ | ----------- |
| GET    | Get users   |
| POST   | Create user |
| PUT    | Update user |
| DELETE | Delete user |

Client → HTTP Request → REST API → HTTP Response

Example:
Request:
GET /users

Response:
[
  {"id":1,"name":"Rahul"},
  {"id":2,"name":"Amit"}
]

## REST API Characteristics
A REST API is:
Stateless
Uses HTTP methods
Uses JSON or XML
Has clear URL structure
Uses status codes

## REST vs Normal API
Normal API may use SOAP, XML, heavy protocols
REST API uses HTTP + JSON → lightweight

### Why REST API is popular
Simple
Fast
Language independent
Works with web, mobile, cloud

## REST API in Spring Boot
Spring Boot makes REST API easy using:
@RestController
@GetMapping
@PostMapping
JSON auto conversion

## Common REST Annotations
| Annotation      | Purpose                 |
| --------------- | ----------------------- |
| @RestController | Marks class as REST API |
| @RequestMapping | Base URL                |
| @GetMapping     | GET API                 |
| @PostMapping    | POST API                |
| @PutMapping     | UPDATE API              |
| @DeleteMapping  | DELETE API              |
| @RequestBody    | Reads JSON input        |
| @PathVariable   | Reads URL value         |
| @RequestParam   | Reads query param       |

## Folder Structure
controller → REST APIs
service → business logic
repository → DB logic
model → data objects

## Flow
Client → REST API → Controller → Service → Repository → Database

## What is POJO
POJO means:
Plain Old Java Object

It is a simple Java class that contains only:
Private fields
Public getters and setters
Constructors
No framework dependency

## Create REST Controller

@RestController
@RequestMapping("/api")
public class HelloController {

    @GetMapping("/hello")
    public String hello() {
        return "Hello from Spring Boot API";
    }
}

The method is public because:
Spring framework must be able to access and invoke it using reflection
External HTTP requests are mapped to this method
Non-public methods cannot be safely invoked by Spring MVC

## @RequestParam vs @PathVariable

### @PathVariable
Used when value is part of the URL path
Example URL
/users/10

Controller
@GetMapping("/users/{id}")
public User getUser(@PathVariable int id) {
    return userService.getUser(id);
}

Used for resource identification

2. @RequestParam
Used when value is in the query string

Example URL
/users?id=10

Controller
@GetMapping("/users")
public User getUser(@RequestParam int id) {
    return userService.getUser(id);
}

Used for filtering, searching, optional values

