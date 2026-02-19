1. Why use @Entity, @Table, @Id, @GeneratedValue? @Entity is to denote that this class needs to be mapped to a database table, each entity class is a table and each field in the class is a column and each object is an entry/row in db @Table is used to tag the table name @Id is used to denote that this field is the primary key @GeneratedValue is used on mostly primary keys to autoincrement the values 
* @Entity Marks the class as a JPA entity, meaning Hibernate/JPA will manage it and map it to a database table.
* @Table(name="...") Used to specify the exact table name (useful if class name ≠ table name). Optional if table name matches class name.
* @Id Marks the field as the Primary Key, uniquely identifying each row.
* @GeneratedValue(strategy=...) Tells JPA how to auto-generate primary key values (like auto-increment / sequence / UUID). Common strategies: IDENTITY, SEQUENCE, AUTO.

Field = column
Object = row
Class = table

2. What is the difference between GenerationType.IDENTITY and other strategies?
    1. IDENTITY = DB gives ID after insert
    2. SEQUENCE = DB gives ID before insert
    3. AUTO = Hibernate chooses
    4. TABLE = Uses a table as counter (slow)

3. How does Lombok work, and what are its pros/cons?
Lombok works at compile time. It uses an annotation processor that automatically generates code like:
* getters/setters
* constructors
* toString()
* equals/hashCode()
So when you write:
@Data class User 
{  
    private String name;
}
During compilation Lombok adds getter/setter methods, so the .class file has them even though you didn’t write them.
Pros: Reduces boilerplate, cleaner and shorter code, fast dev
Cons: Difficult to debug, adds dependency 

4. Repository layer:
How do you define a repository interface for User?
You define a repository interface by creating an interface and extending a Spring Data repository like JpaRepository.

Example:
public interface UserRepository extends JpaRepository<User, Long> {
}

User = entity class
Long = primary key type

Spring will automatically generate the implementation at runtime.

What methods does JpaRepository provide?
findAll()
findById(id)
save(entity)
deleteById(id)
existsById(id)
count()
delete(entity)

How do you write custom queries?
In Spring Data JPA, you write custom queries mainly in 3 ways:

1. Query Method Naming (Most common)
Spring generates query automatically from method name.
List<User> findByName(String name);
User findByEmail(String email);
List<User> findByAgeGreaterThan(int age);

2️. Using @Query (JPQL)
Write your own JPQL query.
@Query("SELECT u FROM User u WHERE u.email = :email")
User getUserByEmail(@Param("email") String email);

3️. Native SQL Query (nativeQuery = true)
Direct SQL query.
@Query(value = "SELECT * FROM user WHERE name = :name", nativeQuery = true)
List<User> findUserByName(@Param("name") String name);

5. Service layer: 
Why use a service layer?
Service layer is used to:
keep business logic separate from controller (Separation of Concerns)
make code cleaner + reusable
avoid controller directly calling repository (better architecture)
easier testing (unit test service)
supports transaction management

How do you handle business logic and transactions?
Business logic:

Written inside service methods, using repository calls.

Example:

@Service
public class UserService {
   private final UserRepository repo;

   public UserService(UserRepository repo) {
       this.repo = repo;
   }

   public User createUser(User user) {
       // validation + rules
       return repo.save(user);
   }
}

Transactions (Very Important)
Spring handles transactions using:
@Transactional
@Transactional
public void transferMoney(Long from, Long to, double amount) {
   // multiple DB operations
}

Meaning:
if everything succeeds → commit
if exception occurs → rollback
So it ensures data consistency when multiple DB operations happen.

6. Controller layer: 
How do you expose REST endpoints?
using annotations like @GetMapping, @PostMapping etc and base url using @RequestMapping

How do you handle validation and exceptions?
Use Bean Validation annotations in DTO:

public class UserDTO {
   @NotBlank
   private String name;

   @Email
   private String email;
}

Then in controller:
@PostMapping
public ResponseEntity<User> create(@Valid @RequestBody UserDTO dto) { ... }

Spring automatically throws MethodArgumentNotValidException if validation fails
Exception Handling (not try-catch in controller)

Instead of try-catch everywhere, we use:
@ControllerAdvice + @ExceptionHandler

@RestControllerAdvice
public class GlobalExceptionHandler {

   @ExceptionHandler(UserNotFoundException.class)
   public ResponseEntity<String> handle(UserNotFoundException ex) {
       return ResponseEntity.status(HttpStatus.NOT_FOUND).body(ex.getMessage());
   }
}

How do you map DTOs to entities?
DTOs are used to avoid exposing entity directly. Mapping can be done manually or using MapStruct/ModelMapper for cleaner code
User user = mapper.map(dto, User.class);

7. Application properties: 
How do you configure the database?
We configure DB in application.properties / application.yml using:

spring.datasource.url=jdbc:postgresql://localhost:5432/testdb
spring.datasource.username=postgres
spring.datasource.password=pass

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true

spring-boot-starter-data-jpa dependency enables JPA + Hibernate integration.
So DB config is mainly via spring.datasource.* properties.

What is the purpose of application.properties?
It stores application configuration like:
DB config
server port
logging level
Spring profiles (dev, prod)
external service URLs
feature flags

Example:
server.port=8081
spring.profiles.active=dev

8. Testing:
How do you write unit/integration tests?
1. Unit Test:
test service methods in isolation
mock dependencies using Mockito
2. Integration Test:
test full flow with DB + Spring context
use @SpringBootTest or @DataJpaTest

What is @SpringBootTest?
@SpringBootTest loads the entire Spring Boot application context for testing.
@SpringBootTest is used for integration testing since it loads the full Spring application context, allowing testing of real beans and configurations
It can optionally start a server:

@SpringBootTest(webEnvironment = WebEnvironment.RANDOM_PORT)
It’s used for integration testing, not unit testing

9. Security: 
How do you secure endpoints?
Use Spring Security:
Enable authentication (JWT / OAuth2 / Basic Auth)
Use authorization with roles/permissions

Examples:
Secure using role-based access
@PreAuthorize("hasRole('ADMIN')")
@GetMapping("/admin")
public String adminOnly() { }

Secure via config
http.authorizeHttpRequests()
    .requestMatchers("/admin/**").hasRole("ADMIN")
    .anyRequest().authenticated();

What is Spring Security?
Spring Security is a framework that provides:
Authentication (who you are)
Authorization (what you can access)
Filters (security chain)
CSRF protection
Session management
Support for OAuth2, JWT, LDAP, SSO

10. General Spring Boot questions:
What is dependency injection?
Dependency Injection (DI) means:
Instead of a class creating its own dependencies (new), Spring provides them automatically.
It’s part of IoC (Inversion of Control).

Example:
public class UserService {
   private final UserRepository repo;

   public UserService(UserRepository repo) {
      this.repo = repo;   // injected by Spring
   }
}

What is autowiring?
Autowiring means Spring automatically injects the required dependency (bean) into another bean.

It can happen through:
constructor injection (best)
field injection (@Autowired)
setter injection

What is the difference between @Component, @Service, @Repository?
@Component
Generic stereotype annotation → Spring will register it as a bean.

@Service
Same as @Component, but used for service/business logic layer.
(semantic clarity)

@Repository
Same as @Component, but used for DAO / DB layer.

Special advantage:
@Repository enables exception translation
(converts JDBC exceptions into Spring DataAccessException)

Repository layer performs actual database operations, like:
fetching data (findAll, findById)
inserting/updating (save)
deleting (deleteById)
running custom queries (@Query, findByName, etc.)

11. In Spring Boot, why do we create a Service layer at all, if Repository already gives save(), findById(), etc.? What extra value does Service add? 
Service layer adds value because it contains business logic + validations, manages transactions (@Transactional), and keeps controller and repository clean (separation of concerns + reusability)

12. Repository vs EntityManager
Spring Data JPA repositories are built on top of EntityManager.

We use EntityManager directly when:
we need custom complex queries
dynamic query building
batch insert/update
using JPQL / native queries manually
fine control like flush(), clear(), persistence context handling

13. Derived Query 
If you write:
User findByEmail(String email);
How does Spring Data JPA know what query to run?
What is this feature called?

It parses the method name:
findByEmail
and auto-generates SQL/JPQL.

Feature name:
Derived Query Methods / Query Method Naming Convention

14. Pagination
Suppose your table has 1 million rows.
Why is findAll() dangerous?
How will you fix it in Spring Boot?

findAll() loads everything into memory → high DB load + high RAM usage → slow response / OutOfMemory.

Fix using:
Page<User> findAll(Pageable pageable);

and pass:
PageRequest.of(page, size)

So data is fetched in small chunks (pages) instead of everything at once.

15. N+1 Problem (very common in enterprise)
What is the N+1 query problem in JPA?
Give a simple example.

When you fetch a list of parent entities, JPA fires:
1 query to fetch the list
then N extra queries to fetch child data for each record
So total = 1 + N queries → performance killer.

Example:
Entities: Department has many Employee

List<Department> depts = departmentRepo.findAll();
for(Department d : depts) {
   System.out.println(d.getEmployees().size());
}

What happens?
Query 1: fetch all departments
Query 2..N: fetch employees for each department

If 100 departments → 101 queries 

Fix:
JOIN FETCH
EntityGraph

16. Optional in findById()
findById() returns Optional because:
the record may not exist
Optional forces you to handle null case safely

If not found:
returns Optional.empty()
it does NOT throw exception by default

Example:

User user = repo.findById(id)
               .orElseThrow(() -> new RuntimeException("User not found"));

So Optional prevents NullPointerException

17. save() vs saveAndFlush()

save()
Saves the entity to persistence context (in-memory)
Actual DB write may happen later (on transaction commit)

saveAndFlush()
Saves and immediately flushes to the database
Forces SQL INSERT/UPDATE immediately

User u = new User();
u.setName("Rahul");
userRepo.save(u); // may not hit DB immediately
userRepo.saveAndFlush(u); // immediately writes to DB

18. @Controller vs @RestController

@Controller
Used for web apps that return HTML pages / JSP / templates
Needs @ResponseBody on methods to return JSON

@RestController
Shortcut for @Controller + @ResponseBody
All methods return JSON/XML directly

19. Why DTO instead of returning Entity?

Security: don’t expose sensitive fields (like password)
Lightweight / Custom: only send fields needed by client
Decouples API from DB: avoid breaking API if Entity changes

// Entity
@Entity
class User {
    private Long id;
    private String name;
    private String password; // sensitive
}

// DTO
class UserDTO {
    private String name; // only expose name
}

// Controller
@GetMapping("/users/{id}")
public UserDTO getUser(@PathVariable Long id){
    User u = userService.findById(id);
    return new UserDTO(u.getName());
}

20. Explain CRUD API flow
CRUD API Flow:
Controller → handles HTTP request
Service → business logic
Repository → DB operations
Entity → maps to DB table

21. JSON Serialization/Deserialization

Serialization is the process of converting an object (in memory) into a format that can be stored or transmitted, like saving to a file or sending over the network.
JSON (JavaScript Object Notation) is a lightweight data format that is easy to read and write for humans and easy to parse for machines.
So, JSON serialization means converting objects into JSON strings.

Example in JavaScript:
const user = {
  name: "Rahul",
  age: 25,
  isActive: true
};

// Serialize object to JSON
const jsonString = JSON.stringify(user);

console.log(jsonString);
// Output: {"name":"Rahul","age":25,"isActive":true}

Here:
user is an in-memory object.

Deserialization (the reverse)
Deserialization is converting a JSON string back into an object.

const jsonString = '{"name":"Rahul","age":25,"isActive":true}';
const userObj = JSON.parse(jsonString);
console.log(userObj.name); // Rahul

22. DTOs
Why do we use a DTO (Data Transfer Object) instead of returning the Entity directly from the controller?

Security → hide sensitive fields (e.g., passwords, internal IDs)
Lightweight → only include fields the client needs, not the entire entity
Decouples API from DB → entity changes don’t break API

ModelMapper mapper = new ModelMapper();
UserDTO dto = mapper.map(user, UserDTO.class);

23. In Spring Boot, which annotation can you put directly on the service method to enforce role-based access?
The annotation is:
@PreAuthorize("hasRole('ADMIN')")

Put it on the service method, e.g.:
@PreAuthorize("hasRole('ADMIN')")
public void deleteUser(Long id){
    userRepo.deleteById(id);
}

Spring will check the logged-in user’s roles before executing the method.

24. 