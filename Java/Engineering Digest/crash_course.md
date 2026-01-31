# Master Java FAST: Ultimate One-Video Java Crash Course 

- Java is an Object Oriented Programming Language

- Java is known for its "Write once, run everywhere" capability, meaning Java code can run on any platform that has a Java Virtual Machine (JVM) installed. This platform is one of Java's biggest strengths

- Install Java = Install JDK

- When you install JDK, you are also installing JVM & JRE

- JDK : Java Development Kit 
It is a comprehensive software development environment used for developing Java applications. It includes everything that you need to develop Java programs, including:
1. The Java compiler (javac) to convert your Java source code (.java files) into bytecode (.class files)
2. Development tools like debugger, documentation, generator (javadoc)
3. Source files for Java core classes
4. JRE (which includes the JVM)

- JRE : Java Runtime Environment
It's needed to run Java applications on a computer. It consists of:
1. The Java Virutal Machine (JVM)
2. Compiled Core classes (like String, Integer, ArrayList, etc) and supporting files (Configuration files that tell Java how to run)
3. No development tools (unlike JDK) - it's meant for end user who just want to run Java applications
4. JRE (Java Runtime Environment) can be installed without JDK since JRE is only needed to run Java applications, while JDK is needed to develop them

- JVM : Java Virtual Machine
It is the actual engine that runs the Java bytecode on any platform

- JDK
    - Development Tools (javac, etc)
    - Source code
    - JRE
        - JVM
        - Core classes (compiled)
        - Supporting files

- To summarize their relationship:
JDK contains JRE, which contains JVM
Developers need JDK to create Java applications
End users only need JRE to run Java applications
JVM is the actual engine that runs the Java bytecode on any platform

- A Java program run through a clear pipeline:
1. Source code is written in .java files
2. Compilation transforms it into platform-independent bytecode (.class)
3. Execution is handled by the JVM, which interprets or compiles the bytecode into native code for the specific operating system and hardware, allowing the program to run seamlessly across different environments

- Java (Test.java) -> Compilation (javac) -> Bytecode (Platform independent) -> Interpretation (JVM) -> Machine code (Platform independent)

- class Test{
    public static void main(String [] args){
        System.out.println("Hello World!");
    }
}

This is the main method in Java, the main method is the entry point of a program. It has a specific signature:
public : Access modifier indicating that the method can be accessed from outside the class
static: Indicates that the method belongs to the class rather than an instance of the class
void : Specifies that the method does not return any value
main : The name of the method
String [] args : The method accepts an array of strings as parameters. This is where the command-line arguments can be passed to your program

Inside the main method:
The line prints the string "Hello World!" to the console.
Breakdown:
System : A class in java.lang package that provides access to the system, including the console
out : An instance of the PrintStream class within the System class, representing the console
println : A method used to print a line of text to the console
"Hello World!" : The string to be printed

The semicolon in Java is crucial element to indicate the end of a statement. It helps the compiler understand the structure of your code by marking the boundaries between different statements

- Data Types:
1. Integral Numbers 
byte (1 byte)
short (2 bytes)
int (4 bytes)
long (8 bytes)
2. Decimal Numbers
float (4 bytes)
double (8 bytes)
3. True/False
boolean (1 bit)
4. Character
char (2 bytes)

-2^31 = Interger.MIN_VALUE
2^31 - 1 = Integer.MAX_VALUE

- Java is not a pure Object Oriented language because:
1. It supports primitive data types
2. It supports static members that can be accessed without creating objects

- Wrapper Class 
A wrapper class in Java is a predefined class that converts a primitive data type into an object

Each primitive type has a corresponding wrapper class:
int → Integer
char → Character
byte → Byte
short → Short
long → Long
float → Float
double → Double
boolean → Boolean

Why wrapper classes are used:
To use primitives in collections like ArrayList
To provide utility methods such as parsing and conversion
To support object-oriented features for primitive values

- Widening Conversion (Type Casting)
Widening conversion in Java is the automatic conversion of a smaller data type into a larger data type

Happens implicitly (no cast needed)
No data loss
Also called implicit casting

Primitive widening order
byte → short → int → long → float → double
char → int → long → float → double

- Narrowing Conversion (Type Casting)
Narrowing conversion in Java is the conversion of a larger data type into a smaller data type

Requires explicit type casting=
May cause data loss
Also called explicit casting

Primitive narrowing order
double → float → long → int → short → byte

- String Creation Methods
String s1 = "Hello"; //String literal
String s2 = new String("Hello"); //Using constructor

- Object Creation & Heap Memory 
In Java, objects are created using the new keyword
All objects are stored in heap memory
Heap memory is shared and managed by the JVM
Memory is allocated at runtime

Example
Student s = new Student();

Student() object → stored in heap
s → reference variable stored in stack
s holds the address of the object in heap

- String Pool vs Heap
String Pool:
Special memory area inside the heap
Stores unique string literals
If the same literal exists, reference is reused
Saves memory

String s1 = "Java";
String s2 = "Java";

s1 and s2 point to same object in string pool

Heap (String Objects):
Stores new String objects
Created using new keyword
Always creates a new object

String s3 = new String("Java");

s3 points to a different object in heap

System.out.println(str1==str2); //true (same reference in pool)
System.out.println(str1==str3); //false (differenct objects)
System.out.println(str1.equals(str3)); //true (same content)

- String Immutability
String name = "John";
name.toUppercase();
System.out.println(name); //Still prints "John"

//Correct way
name = name.toUpperCase(); //Creates new string

- Common String Operations
String text = "Hello World";

//Length
System.out.println(text.length()); //11

//Accessing characters
System.out.println(text.charAt(0)); //'H'

//Substring
System.out.println(text.substring(0,5)); //"Hello"

//Contains, startsWith, endsWith
System.out.println(text.contains("World")); //true

//Replace
String newText = text.replace("World", "Java");

- Arithmetic Operators 
+ - / * %
++ 
--

- Bitwise Operators
&, |, ^, !, >>, <<

- Logical Operators
Logical operators are used to combine multiple boolean expressions or conditions
&&
||
!

- Conditional Statements
Allow the program to make decisions based on conditions and execute specific blocks of code depending on the outcome
if statement
if-else statement
if-else if Ladder
switch statement (works with int,char,String and enum types)
Ternary Operator (variable = (condition) ? value_if_true: value_if_false;)

- Loops
for Loop
Enhanced for Loop (for-each Loop)
while Loop
do-while Loop

- Arrays
An Array is a data structure that stores a fixed-size sequential collection of elements of the same type

Declaration:
An array must be declared with a specific data type
int [] numbers; //Recommended style
int numbers[]; //Allowed but less common

Creation:
Arrays are created using the new keyword, and their size is specified
numbers = new int[5]; //Creates an array of size 5

Initialization:
Array elements can be initialized individually or in bulk
numbers[0] = 10; //Initialize individual elements
numbers[1] = 20;

int [] values = {1,2,3,4,5}; //Combined declaration, creation and initialization

- OOPs : Object Oriented Programming System
A programming paradigm that uses objects and classes to design and implement software solutions

Key Concepts:
1. Class
A class is a blueprint for creating objects. It defines the structure (fields) and behavior (methods) of objects
2. Object 
An object is an instance of a class. It represents a real-world entity and has attributes and behaviors
3. Encapsulation
Encapsulation is the practice of bundling data (fields) and methods (functions) that operate on the data into a single unit (class). It also involves restricting direct access to some components using access modifiers (e.g private, protected)
4. Inheritance 
Inheritance allows a class to acquire properties and methods of another class. It supports code 
Types:
Single - One child class inherits from one parent class
Multilevel - A class inherits from another derived class
Hierarchical - Multiple child classes inherit from one parent class

Java does not support Multiple Inheritance
Reason : To avoid ambiguity, especially the Diamond Problem
Solution : Multiple inheritance is supported using interfaces
This avoids method ambiguity by enforcing implementation
5. Polymorphism
Polymorphism allows methods to perform different tasks based on the object that calls them
It can be achieved via:
- Runtime Polymorphism (Method Overriding):
Run-time polymorphism is achieved through method overriding, where a subclass provides a specific implementation of a method already defined in its parent class. The method to be called is determined at runtime based on the object
- Compile-time Polymorphism (Method Overloading):
Method Overloading in Java is a feature that allows a class to have multiple methods with the same name but different parameter lists. It enables a method to perform different tasks depending on the arguments passed to it
6. Abstraction
Abstraction focuses on showing only the essential details while hiding the implementation. It is achieved through abstract classes and interfaces

- Constructor
A constructor is a special method used to initialize objects

Name is same as class name
No return type
Automatically called when object is created using new

Example
class Student {
    int id;
    String name;

    Student(int id, String name) {
        this.id = id;
        this.name = name;
    }
}

- this Keyword
this is a reference variable that refers to the current object

Uses of this
To distinguish instance variables from parameters
To call another constructor of the same class
To pass current object as parameter

Example
this.id = id;      // refers to current object variable

- Abstract Class
Declared using the abstract keyword
Can include both abstract methods (methods without a body) and concrete methods (methods with a body)
Cannot be instantiated directly
Acts as a blueprint for subclasses, which must implement the abstract methods

- Access Modifiers
| Access Modifier      | Scope within the Class | Scope within the Package | Scope in Subclasses (Different Package) | Scope Everywhere |
| -------------------- | ---------------------- | ------------------------ | --------------------------------------- | ---------------- |
| public               | Yes                    | Yes                      | Yes                                     | Yes              |
| protected            | Yes                    | Yes                      | Yes                                     | No               |
| default (no keyword) | Yes                    | Yes                      | No                                      | No               |
| private              | Yes                    | No                       | No                                      | No               |

- Interface 
Class -> Blueprint for object
Interface -> Blueprint for class
By Interface, we achieve abstraction and multiple inheritance
It can have abstract methods, static constants, static methods and default methods

- Static Methods in Interface
Used for utility operations that are related to the interface but don't need instance state
Cannot be overriden by implementing classes
Called directly on the interface (not through instance)

- Default Methods in Interface
Provide optional functionality to implementing classes
Can be overridden if needed
Can use other interface methods (abstract or default)
Called through instance

- Multithreading
The CPU, often referred to as the brain of the computer, is responsible for executing instructions from programs. It performs basic arithmetic, logic, control, and input/output operations specified by instructions

- Core
A core is an individual processing unit within a CPU
Modern CPUs can have multiple cores, allowing them to perform multiple tasks simultaneously

A quad-core processor has four cores, allowing it to perform four tasks simultaneously. For instance, one core could handle your web browser, another your music player, another a download manager, and another a background system update

- Program
A program is a set of instructions written in a programming language that tells the computer how to perform a specific task

Microsoft Word is a program that allows users to create and edit documents

- Process
A process is an instance of a program that is being executed. When a program runs, the operating system creates a process to manage its execution

When we open Microsoft Word, it become a process in the operating system

- Thread
A thread is the smallest unit of execution within a process. A process can have multiple threads, which share the same resources but can run independently

A web browser like Google Chrome might use multiple threads for different tab, with each tab running as a separate thread

- Multitasking
Multitasking allows an operating system to run multiple processes simultaneously. On single-core CPUs, this is done through rapidly switching between tasks. On multi-core CPUs, true parallel execution occurs, with tasks distributed across cores. The OS scheduler balances the load, ensuring efficient and responsive system performance

Example:
We are browsing the internet wile listening to music and downloading a file

Multitasking utilizes the capabilties of a CPU and its cores. When an operating system performs multitasking,it can assign different tasks to different cores. This is more efficient than assigning all the tasks to a single core

- Multithreading
Multithreading refers to the ability to execute multiple threads within a single process concurrently

A web browser can use multithreading by having separate threads for rendering the page, running JavaScript, and managing user inputs. This makes the browser more responsive and efficient

- Multitasking vs Multithreading 
Multitasking can be achieved through multithreading where each task is divided into threads that are managed concurrently

While multitasking typically refers to the running of multiple applications, multithreading is more granular, dealing with multiple threads withing the same application or process

Multitasking operates at the level of processes, which are the operating system's primary units of execution

Multithreading operates at the level of threads, which are smaller units within a process

Multitasking allows us to run multiple applications simultaneously, improving productivity and system utilization

Multithreading allows a single application to perform multiple tasks at the same time, improving application performance and responsiveness

The office manager (OS) assigns different employees (processes) to work on different projects (applications) simultaneously. Each employee works on a different project independently.

Within a single project (application), a team (process) of employees (threads) works on different parts of the project at the same time, collaborating and sharing resources

Example: AMD Ryzen 9 5900HS Octa core
Multitasking (Managed by OS)
Word                                Firefox
(User input, Spell checker)     (Music, Videos)

Java provides robust support for multithreading, allowing developers to create applications that can perform multiple tasks simultaneously, improving performance and responsiveness

In Java, multithreading is the concurrent execution of two or more threads to maximize the utilization of the CPU. Java's multithreading capabilities are part of the java.lang package, making it easy to implement concurrent execution

In a single-core environment, Java's multithreading is managed by the JVM and the OS, which switch between threads to give teh illusion of concurrency. The threads share the single core, and time-slicing is used to manage execution

In a multi-core environment, Java's multithreadng can take full advantage of the available cores. The JVM can distribute threads across multiple cores, allowing true parallel execution of threads

- Thread
A thread is a lightweight process, the smallest unit of processing. Java supports multithreading through its java.lang.Thread class and the java.lang.Runnable interface

When a Java program starts, one thread begins running immediately, which is called the main thread. This thread is responsible for executing the main method of a program

To create a new thread in Java, you can either extend the Thread class or implement the Runnable interface

- Without Multithreading
public class WithoutMultiThreading {

    public static void main(String[] args) {

        long startTime = System.currentTimeMillis();

        long sum = 0;
        for (int i = 1; i <= 1000000000; i++) {
            sum += i;
        }
        System.out.println("Sum: " + sum);

        int count = 0;
        for (int i = 1; i <= 500000000; i++) {
            if (i % 10 == 7) {
                count++;
            }
        }
        System.out.println("Count of numbers ending in 7: " + count);

        System.out.println(
            "Time taken: " + (System.currentTimeMillis() - startTime) + " ms"
        );
    }
}

- With Multithreading

NumberCounter.java
package com.ok.javainonevideo;

public class NumberCounter extends Thread {

    @Override
    public void run() {
        int count = 0;
        for (int i = 1; i <= 500000000; i++) {
            if (i % 10 == 7) {
                count++;
            }
        }
        System.out.println("Count of numbers ending in 7: " + count);
    }
}

SumCalculator.java
package com.ok.javainonevideo;

public class SumCalculator implements Runnable {

    @Override
    public void run() {
        long sum = 0;
        for (int i = 1; i <= 1000000000; i++) {
            sum += i;
        }
        System.out.println("Sum: " + sum);
    }
}

package com.ok.javainonevideo;

public class WithMultiThreading {

    public static void main(String[] args) {

        long startTime = System.currentTimeMillis();

        NumberCounter thread1 = new NumberCounter();
        SumCalculator sumCalculator = new SumCalculator();
        Thread thread2 = new Thread(sumCalculator);

        thread1.start();
        thread2.start();

        try {
            thread1.join();
            thread2.join();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        System.out.println(
            "Time taken: " + (System.currentTimeMillis() - startTime) + " ms"
        );
    }
}

- Exception
An exception is an unexpected event that occurs during program execution and disrupts the normal flow of the program

Example:
int a = 10 / 0;   // ArithmeticException

- Exception Handling in Java
Exception handling is the mechanism to handle runtime errors gracefully so the program does not crash

Java uses 5 keywords:
try
catch
finally
throw
throws

- Collection Framework
It provides a set of interfaces and classes that help in managing groups of object

 Before the introduction of the Collection Framework in JDK 1.2, Java used to rely on a variety of classes like Vector, Stack, Hashtable, and arrays to store and manipulate groups of objects

 These classes had several drawbacks:
 1. Inconsistency: Each class had a different way of managing collections, leading to confusion and a steep learning curve
 2. Lack of inter-operability: These classes were not designed to work together seamlessly
 3. No common interface: There was no common interface for all these classes, which meant you couldn't write generic algorithms that could operate on different types of collections

 Iterable
  |
  v
Collection
  |
  +----------------------+----------------------+----------------------+
  |                      |                      |
  v                      v                      v
List                   Set                   Queue
  |                      |                      |
  v                      v                      v
ArrayList             HashSet               LinkedList
LinkedList             LinkedHashSet          PriorityQueue
Vector                 TreeSet               Deque
Stack                  EnumSet                |
CopyOnWriteArrayList   ConcurrentSkipListSet  +-----------------------------+
                       SortedSet              |            |               |
                       CopyOnWriteArraySet    v            v               v
                                            ArrayDeque   LinkedList   ConcurrentLinkedDeque

                                            BlockingQueue
                                                 |
                                                 v
                                            ArrayBlockingQueue
                                            LinkedBlockingQueue
                                            PriorityBlockingQueue
                                            SynchronousQueue
                                            DelayQueue
                                            ConcurrentLinkedQueue
- Map
Map is not part of Collection
Map (separate interface)
  |
  +----------------------+-----------------------+
  |                      |                       |
  v                      v                       v
Hash-based Maps       SortedMap             ConcurrentMap
  |                      |                       |
  v                      v                       v
HashMap               TreeMap               ConcurrentHashMap
  |                      |
  +---------+            v
  |         |        NavigableMap
  v         v
LinkedHashMap   Hashtable (legacy)
WeakHashMap
IdentityHashMap
                         |
                         v
                   ConcurrentSkipListMap

- Important Collection Framework
List --> ArrayList & LinkedList
Set --> HashSet & LinkedHashSet
Map --> HashMap & LinkedHashMap

- ArrayList
ArrayList < Integer > arrayList = new ArrayList();
arrayList.add(1);

ArrayList initial capacity is 0
First allocation is 10
Resizing happens by 1.5x

- Linked List
List < Integer > linkedList = new LinkedList<>();
linkedList.add(1);

Java LinkedList is implemented as a doubly linked list

Each node stores:
data
reference to previous node
reference to next node

So traversal is possible in both directions

- Set
Set < Integer > set = new HashSet<>();
set.add(1);

No duplicates allowed
Set has O(1) search (HashSet)
HashSet uses a hash function
Same input → same hash output → index

Set < Integer > set = new LinkedHashSet<>();

A HashSet + LinkedList
Maintains insertion order
No duplicates allowed

- Map
Map < Integer , String > map = new HashMap<>();
map.put(1, "Rahul");

Stores data in key–value pairs
Keys are unique
Values can be duplicate
Map is NOT part of the Collection interface

- Memory in Java
In Java, memory is mainly divided into two areas:

Stack Memory – stores primitive variables and references to objects, follows LIFO (Last In First Out)

Heap Memory – stores objects and instance variables, managed by Garbage Collector (GC)