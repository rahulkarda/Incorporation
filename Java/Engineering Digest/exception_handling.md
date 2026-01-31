# Master Exceptions in Java: Try, Catch, Finally, Throw, Throws, try-with-resources & Custom Exception

- Types of errors
1. Syntax error
2. Logical error
3. Runtime error

1. Syntax Error
Occurs when Java grammar rules are violated
Detected at compile time
Program does not compile

Example
int a = 10   // missing semicolon

2. Logical Error
Program compiles and runs, but gives wrong output
Caused by incorrect logic
Hardest to detect

Example
int a = 10, b = 5;
System.out.println(a - b); // should be addition

3. Runtime Error
Occurs during program execution
Program compiles but crashes at runtime
Represented by exceptions

Example
int a = 10 / 0;   // ArithmeticException

- Handling Exceptions in Java
Exception handling is the process of preventing program termination when a runtime error occurs and handling it gracefully so that the normal flow of the application can be maintained

Java handles exceptions using try–catch–finally, throw, and throws
1. try–catch
Used to catch and handle exceptions

try {
    int a = 10 / 0;
} catch (ArithmeticException e) {
    System.out.println("Cannot divide by zero");
}

2. Multiple catch blocks
try {
    String s = null;
    s.length();
} catch (NullPointerException e) {
    System.out.println("Null value");
} catch (Exception e) {
    System.out.println("General exception");
}

3. finally
Always executes
Used for cleanup (closing files, DB connections)

try {
    int a = 10 / 2;
} finally {
    System.out.println("Always executed");
}

4. throw
Used to explicitly throw an exception
throw new ArithmeticException("Invalid operation");

5. throws
Used in method declaration to pass responsibility to caller

void readFile() throws IOException {
}

- Exception 
It is an event that disrupts the normal flow of the program. It is an object which is thrown at runtime

- toString() Method
toString() is a method of the Object class
It returns a string representation of an object
Automatically called when an object is printed

- Hierarchy
java.lang.Object
 └── java.lang.Throwable
     ├── java.lang.Error
     │   ├── java.lang.VirtualMachineError
     │   │   ├── java.lang.OutOfMemoryError
     │   │   └── java.lang.StackOverflowError
     │   └── java.lang.LinkageError
     │       ├── java.lang.ClassFormatError
     │       └── java.lang.NoClassDefFoundError
     │
     └── java.lang.Exception
         ├── java.lang.RuntimeException
         │   ├── java.lang.ArithmeticException
         │   ├── java.lang.NullPointerException
         │   ├── java.lang.IndexOutOfBoundsException
         │   └── java.lang.IllegalArgumentException
         │
         ├── java.io.IOException
         │   ├── java.io.FileNotFoundException
         │   └── java.io.EOFException
         │
         ├── java.sql.SQLException
         ├── java.lang.reflect.InvocationTargetException
         ├── java.net.SocketException
         └── java.net.UnknownHostException

- Stack Trace
Stack trace is a detailed report printed by JVM when an exception occurs
It shows what happened, where it happened, and how the program reached there

What a stack trace contains:
1 Exception name
2 Exception message
3 Method call sequence (top to bottom = latest to earliest call)
4 Class name
5 File name
6 Line number

public class Demo {
    static void m1() {
        m2();
    }

    static void m2() {
        int a = 10 / 0;
    }

    public static void main(String[] args) {
        m1();
    }
}
Output (stack trace)
Exception in thread "main" java.lang.ArithmeticException: / by zero
    at Demo.m2(Demo.java:7)
    at Demo.m1(Demo.java:3)
    at Demo.main(Demo.java:11)

- Checked & Unchecked Exception

1. Checked Exceptions
Checked at compile time
Compiler forces handling
Must use try-catch or throws

Examples:
IOException
FileNotFoundException
SQLException
ClassNotFoundException
EOFException

Example
FileReader fr = new FileReader("a.txt"); // compile-time error

Correct way:
try {
    FileReader fr = new FileReader("a.txt");
} catch (IOException e) {
    e.printStackTrace();
}

or

public static void readFile() throws IOException {
    FileReader fr = new FileReader("a.txt");
}

2. Unchecked Exceptions
Checked at runtime
Compiler does NOT force handling
Programming mistakes

Examples:
NullPointerException
ArithmeticException
ArrayIndexOutOfBoundsException
ClassCastException
IllegalArgumentException

Example
int a = 10 / 0; // ArithmeticException

- throws keyword
void readFile() throws IOException {
    throw new IOException("File not found");
}

throws is used to declare that a method may pass an exception
throws is required only when a checked exception is thrown and not handled inside the method

- throw keyword
throw new ExceptionType("Error message");

throw is used to actually throw an exception
Used inside method/block

- finally keyword
finally block always executes, even if the try or catch block contains return statements
You can use try without catch only if you have finally

public class FinallyExample {
    public static void main(String[] args) {
        try {
            int data = 25 / 0;
        } catch (ArithmeticException e) {
            System.out.println("Exception caught: " + e.getMessage());
        } finally {
            System.out.println("Finally block executed");
        }
        System.out.println("Rest of the code...");
    }
}

Output:
Exception caught: / by zero
Finally block executed
Rest of the code...

Use Case: Resource Cleanup
import java.io.*;

public class FinallyResourceExample {
    public static void main(String[] args) {
        BufferedReader reader = null;
        try {
            reader = new BufferedReader(new FileReader("test.txt"));
            System.out.println(reader.readLine());
        } catch (IOException e) {
            System.out.println("Error: " + e.getMessage());
        } finally {
            try {
                if (reader != null) reader.close();
                System.out.println("Resource closed");
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}

finally ensures file stream closes, preventing resource leaks

- Try-With-Resources in Java
Try-with-resources is a feature introduced in Java 7 that automatically closes resources when the try block is finished, even if exceptions occur

Syntax:
try (ResourceType resource = new ResourceType()) {
    // use the resource
} catch (ExceptionType e) {
    // handle exceptions
}

The resource must implement java.lang.AutoCloseable (or Closeable)
No need for finally to close the resource manually

- Custom Exceptions
A custom exception is a user-defined exception class that extends Exception (checked) or RuntimeException (unchecked)

Useful when built-in exceptions don’t clearly describe a problem in your application
Helps make code more readable and maintainable

1. Creating a Custom Exception
Checked Exception (extends Exception)
class AgeException extends Exception {
    AgeException(String message) {
        super(message);
    }
}

2. Unchecked Exception (extends RuntimeException)
class InvalidInputException extends RuntimeException {
    InvalidInputException(String message) {
        super(message);
    }
}

3. Throwing a Custom Exception
public class CustomExceptionDemo {
    static void checkAge(int age) throws AgeException {
        if (age < 18) {
            throw new AgeException("Age must be 18 or above");
        }
        System.out.println("Age accepted: " + age);
    }

    public static void main(String[] args) {
        try {
            checkAge(15);
        } catch (AgeException e) {
            System.out.println("Caught Exception: " + e.getMessage());
        }
    }
}


Output:
Caught Exception: Age must be 18 or above