# SOLID Design Principles
SOLID is an acronym for five object-oriented design principles:
S → Single Responsibility Principle (SRP)
O → Open/Closed Principle (OCP)
L → Liskov Substitution Principle (LSP)
I → Interface Segregation Principle (ISP)
D → Dependency Inversion Principle (DIP)

## SOLID principles map to OOP concepts
| SOLID | OOP Concept                                                                     |
| ----- | ------------------------------------------------------------------------------- |
| SRP   | Encapsulation (1 class = 1 responsibility)                                      |
| OCP   | Abstraction / Polymorphism (extend, don’t modify)                               |
| LSP   | Inheritance (subtypes replace base types safely)                                |
| ISP   | Abstraction / Interfaces (small, specific interfaces)                           |
| DIP   | Abstraction / Dependency Injection (depend on interfaces, not concrete classes) |

## Problems without design principles:
God classes (too many responsibilities)
Rigid code (hard to extend)
Fragile inheritance (subclasses break behavior)
Fat interfaces (unneeded methods)
Tight coupling (hard to reuse/test)
Code duplication

## Single Responsibility Principle (SRP)
A class should have only one reason to change. Each class does one job

// BAD: Handles both user data and email sending
class User {
    String name;
    void saveToDB() { /* save user */ }
    void sendEmail() { /* send email */ }
}

// GOOD: Separate responsibilities
class User {
    String name;
    void saveToDB() { /* save user */ }
}

class EmailService {
    void sendEmail(User user) { /* send email */ }
}

## Open/Closed Principle (OCP)
A class should be open for extension, closed for modification

// BAD: Modify PaymentProcessor for each new type
class PaymentProcessor {
    void pay(String type) {
        if(type.equals("CreditCard")) { /* process */ }
        else if(type.equals("PayPal")) { /* process */ }
    }
}

// GOOD: Extend without modifying
interface PaymentMethod {
    void pay();
}

class CreditCardPayment implements PaymentMethod {
    public void pay() { /* process */ }
}

class PayPalPayment implements PaymentMethod {
    public void pay() { /* process */ }
}

class PaymentProcessor {
    void process(PaymentMethod payment) {
        payment.pay();
    }
}

## Liskov Substitution Principle (LSP)
Subclasses should be substitutable for their base classes without breaking behavior

// BAD: Rectangle and Square violate LSP
class Rectangle {
    int width, height;
    void setWidth(int w) { width = w; }
    void setHeight(int h) { height = h; }
}

class Square extends Rectangle {
    void setWidth(int w) { width = w; height = w; } // breaks expectations
    void setHeight(int h) { width = h; height = h; }
}

// GOOD: Use separate interfaces
interface Shape {
    int area();
}

class Rectangle implements Shape {
    int width, height;
    public int area() { return width * height; }
}

class Square implements Shape {
    int side;
    public int area() { return side * side; }
}

#### 3 Liskov Substitution Principle Rules
1. Signature Rule
A subclass must preserve the method signatures of the base class.
Method names, parameters, return types and exceptions must remain compatible so that the subclass can be used wherever the base class is expected.
2. Property (Invariant) Rule
A subclass must preserve the properties and invariants of the base class
Any condition that is always true for the base class must also remain true for the subclass
A subclass must not change the historical behavior of the base class
3. Method (Behavior) Rule
A subclass must preserve the behavioral contract of the base class
It must not strengthen preconditions or weaken postconditions

## Interface Segregation Principle (ISP)
Clients should not be forced to depend on interfaces they do not use
Many small, specific interfaces are better than one large interface

### Problem
“Fat” interfaces force classes to implement methods they don’t need
Leads to unnecessary code and confusion

// BAD: Fat interface
interface Worker {
    void work();
    void eat();
}
// Robot does not eat, but is forced to implement it
class Robot implements Worker {
    public void work() { /* working */ }
    public void eat() { /* not applicable */ }
}

GOOD: Split into small interfaces
interface Workable {
    void work();
}
interface Eatable {
    void eat();
}
class Human implements Workable, Eatable {
    public void work() { /* working */ }
    public void eat() { /* eating */ }
}
class Robot implements Workable {
    public void work() { /* working */ }
}

## Dependency Inversion Principle (DIP)
High-level modules should not depend on low-level modules
Both should depend on abstractions

### Problem
High-level code tightly coupled to concrete implementations
Hard to change, test, or extend

// BAD: High-level class depends on concrete class
class MySQLDatabase {
    void connect() { /* connect */ }
}

class UserService {
    MySQLDatabase db = new MySQLDatabase()
    void saveUser() {
        db.connect();
    }
}

// GOOD: Depend on abstraction
interface Database {
    void connect();
}

class MySQLDatabase implements Database {
    public void connect() { /* connect */ }
}

class MongoDatabase implements Database {
    public void connect() { /* connect */ }
}

class UserService {
    private Database db;

    // Dependency Injection
    UserService(Database db) {
        this.db = db;
    }

    void saveUser() {
        db.connect();
    }
}

## How DIP enables OCP (flow)
Open/Closed Principle is often achieved by applying Dependency Inversion (along with abstraction and polymorphism)

Without DIP:
High-level code → Concrete implementation
Adding a new feature = modifying existing code → OCP violated

With DIP:
High-level code → Interface ← New implementation
Adding a new feature = add new class → OCP satisfied
So:

OCP = goal
DIP = key mechanism/technique to achieve that goal