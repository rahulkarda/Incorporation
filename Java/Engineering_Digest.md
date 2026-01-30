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


