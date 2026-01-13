# Introduction To System Design

## Low Level Design (LLD)
LLD is the blueprint that guides developers on how to implement specific components of a system, such as classes, methods, algorithms, and data structures
LLD focuses on:
1. Scalability - System should handle growth (users, features, data)
2. Maintainability - Easy to understand, modify, and debug
3. Reusability - Components/classes can be reused across the system

LLD = OOP + SOLID + Design Patterns
| Pillar          | Achieved Using                    |
| --------------- | --------------------------------- |
| Scalability     | Abstraction, Interfaces, Patterns |
| Maintainability | SOLID, Clean Code                 |
| Reusability     | Inheritance, Composition          |

## High Level Design
Tech stack selection
Database choice
Scaling strategy
Cost optimization
System components & services
Data flow between services
APIs & contracts
Load balancers, caches, queues
Replication & sharding
Failure handling
Security & auth
Monitoring

### LLD vs HLD vs DSA
HLD → System Architecture 
LLD → Code Structure 
DSA → Tool 
All three contribute to the Application 

HLD	System components, services, data flow, scaling
LLD	Classes, interfaces, patterns, module design
DSA	Algorithms + data structures used inside LLD
So:
DSA is not separate from LLD → it is used inside LLD
LLD depends on DSA
HLD guides LLD

### Correct relationship:
HLD → LLD → DSA → Code → Application

### About the analogy
DSA is the brain → logic & efficiency
LLD is the skeleton → structure & shape
HLD is the blueprint → overall plan