# What is UML Diagrams | Class & Sequence Diagrams with Real Examples

Application representation - 
1. Paragraphs
2. Diagrams (Better way)

## UML Diagrams - 
1. Structural (Static) - Class Diagram
2. Behavioural (Dynamic) - Sequence Diagram

## Class Diagram -
1. Class Structure 
2. Association/Connection

## Class Structure
### UML Visibility Symbols
| Symbol | Meaning           | Java/C++ Equivalent |
| ------ | ----------------- | ------------------- |
| `+`    | Public            | `public`            |
| `-`    | Private           | `private`           |
| `#`    | Protected         | `protected`         |
| `~`    | Package / Default | no keyword          |


### Example 

## Code Mapping
class Car {
    private String brand;
    private String model;
    private int engineCC;

    public void startEngine() {}
    public void stopEngine() {}
    public void accelerate() {}
    public void brake() {}
}

## Class Diagram
+------------------------+
|          Car           |
+------------------------+
| - brand   : String     |
| - model   : String     |
| - engineCC: int        |
+------------------------+
| + startEngine(): void |
| + stopEngine(): void  |
| + accelerate(): void |
| + brake(): void       |
+------------------------+

## Meaning
| Section | Purpose                     |
| ------- | --------------------------- |
| Top     | Class Name                  |
| Middle  | Characteristics / Variables |
| Bottom  | Behaviours / Methods        |

## Abstract Class
Abstract classes in UML are marked using <<abstract>> stereotype and contain abstract methods shown in italics
An abstract class is a class that cannot be instantiated and is used as a base class to provide common functionality and enforce method implementation in subclasses
+---------------------------+
|      <<abstract>>         |
|         Vehicle           |
+---------------------------+
| - speed : int             |
| - weight : int            |
+---------------------------+
| + start() : void          |
| + stop() : void           |
| + move() : void           |
| # calculateMileage():double|
+---------------------------+

## Class Association
Association represents a relationship between two classes
1. Class association - Inheritance (Relationship between classes at design time)
2. Object association - Aggregation, Composition, Simple Association (Relationship between objects at runtime)

### Inheritance — IS-A
One class is a specialized form of another class

Example:
class Vehicle {}
class Car extends Vehicle {}

Meaning:
Car IS A Vehicle

Properties
Compile-time relationship
Reuse parent behavior
Supports polymorphism

### Association — HAS-A (generic)
One object knows or uses another object

Example:
class Car {
    Driver driver;
}

Meaning:
Car HAS A Driver
Objects can exist independently

3. Aggregation — HAS-A (weak ownership)
Whole–part relationship but parts can live independently

Example:
class Team {
    Player player;
}
If Team is destroyed, Player still exists

4. Composition — HAS-A (strong ownership)
Part cannot exist without whole

Example:
class House {
    Room room;
}
If House is destroyed, Room is destroyed

## UML arrows
Inheritance   : A ──▷ B   (hollow triangle)
Association   : A ───── B (Simple line)
Aggregation   : A ◇──── B   (hollow diamond)
Composition   : A ◆──── B   (filled diamond)
Dependency    : A ----> B   (dotted arrow)

Meaning:
Inheritance → IS-A
Association → HAS-A (normal)
Aggregation → HAS-A (weak)
Composition → HAS-A (strong)
Dependency → Uses temporarily

## Purpose of Class Diagrams
This is the only UML that can appropriately depict various aspects of the OOPs concept
Proper design and analysis of applications can be faster and efficient
It is the base for deployment and component diagram
It incorporates forward and reverse engineering

## Code showing HAS-A relationships
1. Association (HAS-A)
class Driver {
    String name;
}

class Car {
    private Driver driver;   // HAS-A

    public Car(Driver driver) {
        this.driver = driver;
    }
}

2. Aggregation (HAS-A, weak)
class Engine {
    int power;
}

class Car {
    private Engine engine;   // Aggregation

    public Car(Engine engine) {
        this.engine = engine;
    }
}
Engine can exist without Car

3. Composition (HAS-A, strong)
class Engine {
    int power;
}

class Car {
    private Engine engine;   // Composition

    public Car() {
        this.engine = new Engine(); // created inside Car
    }
}
Engine cannot exist without Car

## Key Difference in Code
| Relationship | Object creation      |
| ------------ | -------------------- |
| Association  | Passed as parameter  |
| Aggregation  | Passed as parameter  |
| Composition  | Created inside class |
