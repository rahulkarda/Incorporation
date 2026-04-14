# Detailed Flow in a Spring Boot Application

1. Application Starts
SpringApplication.run(App.class, args);

What happens:
Bootstraps the app
Creates Application Context (IoC container)
Scans components (@Component, @Service, etc.)

2. Dependency Injection (IoC)

Using Spring Framework:
Beans are created and managed
Dependencies are injected automatically

Example:
@Autowired
UserService userService;

3. Embedded Server Starts
Spring Boot starts:
Tomcat (default)

No need for external server

4. Client Sends Request

Example:
GET /users

5. Request Hits DispatcherServlet (FRONT CONTROLLER)
This is the heart of Spring MVC

Responsibilities:
Receives all HTTP requests
Routes them to correct controller

6. Handler Mapping
Finds which controller method should handle request

Example:
@GetMapping("/users")

7. Controller Layer
Handles request

Calls service layer
@GetMapping("/users")
public List<User> getUsers() {
    return userService.getUsers();
}

8. Service Layer
Contains business logic
public List<User> getUsers() {
    return userRepository.findAll();
}

9. Repository Layer
Interacts with database

Uses JPA/Hibernate
userRepository.findAll();

10. Database Interaction
Query executed
Data returned

11. Response Flow Back

Data goes:
DB → Repository → Service → Controller

12. Response Conversion
Object → JSON using Jackson

13. Response Sent to Client

Example:
[
  { "id": 1, "name": "Rahul" }
]

## Visual Flow (Remember This)
Client
  ↓
DispatcherServlet
  ↓
Controller
  ↓
Service
  ↓
Repository
  ↓
Database
  ↑
Response (JSON)