# Inheritance & Polymorphism in OOPs

## Inheritance
One class acquires properties & methods of another class using extends

### Key points:
Promotes code reuse
Creates IS-A relationship
Supports method overriding
Base class → Parent / Super
Derived class → Child / Sub
Java supports single inheritance with classes, multiple via interfaces

## Polymorphism
Same method name, different behavior

### Types
1. Static Polymorphism (Compile-time)
Achieved using Method Overloading
Features:
Same method name
Different parameters
Resolved at compile time
No inheritance required

add(int a, int b)
add(double a, double b)

2. Dynamic Polymorphism (Run-time)
Achieved using Method Overriding
Features:
Same method signature
Parent & child class required
Decided at runtime
Uses inheritance

Parent p = new Child();
p.show();   // Child's method runs