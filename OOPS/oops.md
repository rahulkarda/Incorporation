# Abstraction vs Encapsulation
Abstraction hides logic, encapsulation hides data
Data security is achieved using encapsulation, not abstraction.

## Solid
| **SOLID Principle**           | **Mapped OOPS Concept(s)** | **How they relate (short)**                     |
| ----------------------------- | -------------------------- | ----------------------------------------------- |
| **S – Single Responsibility** | Encapsulation              | One class encapsulates one responsibility       |
| **O – Open/Closed**           | Abstraction, Polymorphism  | Extend behavior without modifying existing code |
| **L – Liskov Substitution**   | Inheritance, Polymorphism  | Child can replace parent without breaking logic |
| **I – Interface Segregation** | Abstraction                | Small, focused interfaces                       |
| **D – Dependency Inversion**  | Abstraction                | Depend on interfaces, not concrete classes      |


## Overloading vs Overriding
| Aspect               | **Method Overloading**                        | **Method Overriding**                       |
| -------------------- | --------------------------------------------- | ------------------------------------------- |
| Definition           | Same method name, **different parameters**    | Same method signature in **parent & child** |
| Parameters           | Must be **different** (type / number / order) | Must be **same**                            |
| Inheritance required | No                                            | Yes                                         |
| Polymorphism type    | **Compile-time**                              | **Runtime**                                 |
| Binding              | Early binding                                 | Late binding                                |
| Return type          | Can differ (but compatible)                   | Same or **covar**                           |

## OOPs achieved
| **OOPS Principle** | **How it is Achieved**                                               | **Key Mechanisms**                                      |
| ------------------ | -------------------------------------------------------------------- | ------------------------------------------------------- |
| **Encapsulation**  | By **wrapping data and methods** into a class and restricting access | `private` fields, public methods (getters/setters)      |
| **Abstraction**    | By **hiding implementation details** and exposing only behavior      | Interfaces, abstract classes                            |
| **Inheritance**    | By **acquiring properties and behavior** from another class          | `extends`, `implements`                                 |
| **Polymorphism**   | By **same interface, different behavior**                            | Method overriding (runtime), overloading (compile-time) |

## extends vs implements
| Aspect               | **extends**                                          | **implements**                          |
| -------------------- | ---------------------------------------------------- | --------------------------------------- |
| Used for             | Inheriting a **class** or extending an **interface** | Implementing an **interface**           |
| Relationship         | *is-a* (class → class / interface → interface)       | *can-do* (class → interface)            |
| Methods              | Inherits method implementations                      | Must implement **all abstract methods** |
| Multiple inheritance | ❌ Not allowed for classes                            | ✅ Allowed (multiple interfaces)         |
| Keywords used by     | `class` / `interface`                                | `class`                                 |
| Code reuse           | ✅ Yes                                                | ❌ No (only contracts)                   |

An interface is a contract that defines abstract methods that a class must implement, supporting multiple inheritance
An abstract class is a class that cannot be instantiated and can contain both abstract methods (without body) and concrete methods (with body)

Interface -> Blueprint for class
Multiple inheritance
Abstraction

### Typical Spring Boot / JPA Flow
User (frontend/client)
      ↓
Controller (REST/API layer)
      ↓
Service (business logic)
      ↓
Repository (data access layer / JPA)
      ↓
Entity (mapped Java object)
      ↓
Database (relational DB)

Step by Step Explanation

User → Controller

User sends a request (HTTP GET/POST)

Controller handles the request and forwards it to Service layer

Controller → Service

Service contains business logic

It decides what needs to be done (validate, calculate, etc.)

Service → Repository

Repository is JPA interface (extends JpaRepository or CrudRepository)

Handles database operations (save, find, delete)

Repository → Entity → Database

Repository uses JPA to map Entity objects to database tables

JPA generates SQL queries under the hood (Hibernate, EclipseLink, etc.)

Data is persisted or fetched from DB

Backflow

Database returns results → mapped to Entity → Repository → Service → Controller → User

Diagrammatically
User
  ↓
Controller
  ↓
Service
  ↓
Repository (JPA)
  ↓
Entity ↔ Database

How data flows (full picture)
User → Controller → DTO → Service → Repository (JPA) → Entity → DB
           ↑                                     ↓
         Mapper ↔                              Data persisted


User sends request → JSON

Controller receives JSON → converts to DTO

Service processes DTO → applies business logic

Repository persists data → maps Entity ↔ DB table using JPA

Mapper converts Entity back to DTO → returned to Controller → User

## Exception handling

java.lang.Object
       ↓
  java.lang.Throwable
       ↓
     Error        Exception
                   ↓
          Checked     Unchecked
