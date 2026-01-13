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

## Sequence Diagram
Type of UML diagram that shows how objects interact in a particular scenario of a system

### Use Cases
Describe how a particular function or use case works step by step
Model object interactions for a specific scenario (like login, checkout, start engine)
Useful for understanding dynamic behavior of a system
Helps in validating logic between objects before implementation

### Key Properties / Features:
Objects/Actors: Represented as boxes at the top (participants)
Lifelines: Vertical dashed lines showing the existence of an object over time
Messages: Horizontal arrows showing method calls or signals between objects
Activation bars: Narrow rectangles on lifelines showing when an object is active/processing
Return messages: Dashed arrows representing return values (optional)
Focus on time sequence: Top → bottom shows chronological order

## Example Sequence Diagram: Start ElectricCar

User            ElectricCar            Battery
 |                    |                   |
 | 1: start() -------->|                   |
 |                    | [activation]      |
 |                    | 2: checkBattery() ->|
 |                    |                   | [activation]
 |                    |                   | 3: statusOk
 |                    |<------------------|
 |                    |<------------------|
 |                    |                   |
 | 4: changeBattery() ->|
 |                    | [activation]      |
 |                    | 5: replace() ----->|
 |                    |                   | [activation]
 |                    |                   | 6: done
 |                    |<------------------|
 |                    |<------------------|

## Key Features Demonstrated:
Objects: User, ElectricCar, Battery
Lifelines: Vertical dashed lines under each object
Messages: Horizontal arrows with method names (start(), checkBattery(), etc.)
Activation Bars: [activation] rectangles while object processes a call
Return Messages: Dashed arrows with return values (statusOk, done)
Time Flow: Top → Bottom

## Legend for message types
Synchronous (blocking call) → solid arrow: →
Asynchronous (non-blocking call) → open arrow: -->
Return message → dashed arrow: --->

## In a typical message lifecycle system, you could have these main operations:
createMsg → Create a new message
destroyMsg → Delete a message
lostMsg → Mark a message as lost or missing
foundMsg → Mark a previously lost message as found
updateMsg → Edit the content or status of a message
readMsg / getMsg → Retrieve a message for viewing
archiveMsg → Move a message to archive
restoreMsg → Bring back an archived message

### Message Lifecycle Sequence Diagram
User          MessageManager         Message
 |                  |                  |
 |--createMsg()---->|                  |
 |                  |--new Message()-->|
 |                  |<--Message--------|
 |<--return Message-|                  |
 |
 |--lostMsg(id)---->|                  |
 |                  |--mark Lost------>|
 |                  |<--Lost Confirm---|
 |<--return Status--|                  |
 |
 |--foundMsg(id)--->|                  |
 |                  |--mark Found----->|
 |                  |<--Found Confirm--|
 |<--return Status--|                  |
 |
 |--destroyMsg(id)-->|
 |                  |--delete Message->|
 |                  |<--Deletion Confirm|
 |<--return Status---|

User creates a message → Manager creates the Message object → returns it
User marks message as lost → Manager updates status → confirms
User marks message as found → Manager updates status → confirms
User destroys the message → Manager deletes → confirms

## Steps to Draw Sequence Diagram
1. Identify use case
2. Identify objects invovled
3. Draw sequence diagram

### ATM Withdrawal – Sequence Diagram

User        ATM        Transaction        Account        CashDispenser
 |           |              |               |                  |
 |--withdraw(amount,accNo)->|               |                  |
 |           |--withdraw(amount,accNo)----->|                  |
 |           |              |--checkAmount->|                  |
 |           |              |<--true--------|                  |
 |           |              |                                  |
 |           |--------------withdrawCash(amount)-------------->|
 |           |              |                                  |
 |           |<-------------return amount----------------------|
 |<----------return amount-------------------------------------|

### happy path 
Sometimes called happy flow is a default scenario featuring no exceptional or error conditions
The path where everything works as expected

## Advanced fragments in Sequence Diagram
1. alt (Alternative / If-Else)
Conditional branches (if-else)

2. opt (Optional / Single Condition)
Single optional action

3. loop (Loop / Iteration)
Repeat actions multiple times
