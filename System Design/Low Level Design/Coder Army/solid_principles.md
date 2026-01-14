# SOLID <-> OOPS Mapping (With Example)

|          SOLID Principle               |     OOPS Concept Used      |                                 Example                                  |
| -------------------------------------- | -------------------------- | ------------------------------------------------------------------------ |
|  SRP (Single Responsibility Principle) | Encapsulation              | `Invoice` handles calculation, `InvoicePrinter` handles printing         |
|  OCP (Open/Closed Principle)           | Polymorphism + Inheritance | New `PaymentMethod` classes added without modifying existing code        |
|  LSP (Liskov Substitution Principle)   | Inheritance                | `ElectricCar` can replace `Car` without breaking behavior                |
|  ISP (Interface Segregation Principle) | Abstraction                | `Printer`, `Scanner`, `Fax` split instead of one big `Machine` interface |
|  DIP (Dependency Inversion Principle)  | Abstraction                | `OrderService` depends on `PaymentGateway` interface, not `Paytm`        |

Blog Reference - https://www.educative.io/blog/solid-principles-oop-c-sharp




