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


## 