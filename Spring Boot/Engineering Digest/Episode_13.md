# Step-by-Step Tutorial: How to Integrate MongoDB in Your Spring Boot Application

## Spring Boot Application Layers

### Controller Layer
Handles HTTP requests and responses
Calls service layer
@RestController
@RequestMapping("/users")

### Service Layer
Contains business logic
Coordinates between controller and repository
@Service

### Repository Layer
Handles database operations
No SQL written manually
public interface UserRepository extends MongoRepository<User, String>

### Model / Entity Layer
Represents database structure
@Document(collection = "users")
Config Layer (optional)
Database configuration, security, beans

### Exception Layer
Centralized error handling
@ControllerAdvice

Flow
Client → Controller → Service → Repository → MongoDB

## MongoDB Integration in Spring Boot 

### Step 1 Project Setup
Add dependency
spring-boot-starter-data-mongodb

### Step 2 Mongo Configuration
In application.properties
spring.data.mongodb.uri=mongodb://localhost:27017/mydb

### Step 3 Mongo Entity
@Document(collection = "users")
public class User {
   @Id
   private String id;
   private String name;
   private int age;
}

### Step 4 Repository
public interface UserRepository extends MongoRepository<User, String> {
   List<User> findByName(String name);
}

### Step 5 Service Layer
@Service
public class UserService {
   private final UserRepository repo;

   public List<User> getAll() {
      return repo.findAll();
   }
}

### Step 6 Data Initialization Optional
@Bean
CommandLineRunner init(UserRepository repo) {
   return args -> repo.save(new User(null,"Rahul",23));
}

### Step 7 Controller
@RestController
@RequestMapping("/users")
public class UserController {

   @GetMapping
   public List<User> getAll() { return service.getAll(); }
}

### Step 8 Test API
Use Postman

GET /users
POST /users

### Step 9 Run Application
Mongo must be running
App starts
CRUD works

### Step 10 Exception Handling
@ControllerAdvice
public class GlobalExceptionHandler {
   @ExceptionHandler(Exception.class)
}

## Mongo vs JPA Layer Difference
| Layer  | JPA           | Mongo           |
| ------ | ------------- | --------------- |
| Entity | @Entity       | @Document       |
| Repo   | JpaRepository | MongoRepository |
| Query  | JPQL          | JSON style      |
| Schema | Fixed         | Flexible        |

## Simple Memory Rule
Spring Boot always follows:
Controller → Service → Repository → Database
Only database type changes
