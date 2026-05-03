# Notes

## Python
Python is both interpreted and compiled

1. Interpreted vs Compiled (CPython)
When you run Python (via CPython), your code is first compiled to bytecode (.pyc files).
Then this bytecode is interpreted by the Python Virtual Machine (PVM).
So: compiled → bytecode, then interpreted at runtime.

2. JIT (Just-In-Time Compilation)
JIT is a technique where code is compiled into machine code at runtime instead of beforehand to improve performance.

Standard CPython does NOT use JIT.
But some Python implementations do:
PyPy → uses JIT, can be faster for long-running programs.
Numba → adds JIT to specific functions (especially numerical code).

## Scripting
Python for scripting:
Python is ideal for scripting because it’s simple, fast to execute, and has powerful libraries for automation

## Platform Independent
Python is platform independent because it runs on a virtual machine (PVM) using bytecode, not directly on hardware

## Casting
If we do want to print out a string and an integer in a single command, the integer can be cast as a string with the str function, and the two strings can then be combined normally. For example, this would work:

result = 10 * 25
print("The result is " + str(result))
Sample output
The result is 250

## print Command
The print command also has built-in functionalities that support combining different types of values. The simplest way is to add a comma between the values. All the values will be printed out regardless of their type:

result = 10 * 25
print("The result is", result)
Sample output
The result is 250

Notice that there is an automatically added whitespace character between the values separated by a comma here.

## Printing with f-strings
What if we want to have more flexibility and control over what we print out? So called f-strings are another way of formatting printouts in Python. The syntax can initially look a bit confusing, but in the end f-strings are often the simplest way of formatting text.

With f-strings the previous example would look like this:

result = 10 * 25
print(f"The result is {result}")
Let's break this apart. In the very beginning of the string we are printing out there is the character f. This tells Python that what follows is an f-string. Within the string, enclosed in curly brackets, is the variable name result. The value it contains becomes a part of the printed string. The printout is exactly the same as in the previous examples:

Sample output
The result is 250

A single f-string can contain multiple variables. For example this code

name = "Mark"
age = 37
city = "Palo Alto"
print(f"Hi {name}, you are {age} years old. You live in {city}.")

## print comma functionality vs f-string
In its simplicity the comma notation of the print command can often be useful, but it does sometimes cause more trouble than it's worth. F-strings are usually a more reliable option. In part 4 you will learn more about the handy features of f-strings when it comes to formatting printouts.

If you are using an older version of Python, f-strings may not work. They were introduced in Python version 3.6. 

## Newline
you can print an empty line by adding an empty print command, or by adding the newline character \n into your string

Each print command usually prints out a line of its own, complete with a change of line at the end. However, if the print command is given an additional argument end = "", it will not print a line change.

## Operands, operators and data types
A calculation usually consists of operands and operators:

The data type of an operand usually determines the data type of the result: if two integers are added together, the result will also be an integer. If a floating point number is subtracted from another floating point number, the result is a floating point number. In fact, if a single one of the operands in an expression is a floating point number, the result will also be a floating point number, regardless of the other operands.

Division / is an exception to this rule. Its result is a floating point number, even if the operands are integers. For example 1 / 5 will result in the floating point number 0.2.

Notice Python also has an integer division operator //. If the operands are integers, it will produce an integer. The result is rounded down to the nearest integer. For example this program

x = 3
y = 2

print(f"/ operator {x/y}") # 1.5
print(f"// operator {x//y}") # 1

## Numbers as input 
A string can be converted into an integer with the function int
year = int(input("Which year were you born? "))

Similarly, a string can be converted into a floating point number with the function float.
height = float(input("What is your height? "))

## Using Variables
Increasing the value of a variable is a very common operation. As such, there is a commonly used shorthand notation which achieves the same result as the explicit summing up above:

sum += number

"Reusing" a variable only makes sense when there is a need to temporarily store things of a similar type and purpose, for example when summing numbers.

## Conditionals
In a conditional statement the keyword if is followed by a condition, such as a comparison of two values. The code block following this header line is only executed if the condition is true.

Notice the colon character following the if header. In the following code there is no colon:

age = 10
if age > 17 #no colon at the end of the following line
    print("You are of age.")
Upon execution this causes an error:

Sample output

File "program.py", line 3
  if age > 17
            ^
SyntaxError: invalid syntax

## Indentation
Python recognises that a block of code is part of a conditional statement if each line of code in the block is indented the same. That is, there should be a bit of whitespace at the beginning of every line of code within the code block. Each line should have the same amount of whitespace.

You can use the Tab key, short for tabulator key, to insert a set amount of whitespace.

Many text editors will automatically indent the following line when the Enter key is pressed after a colon character. When you want to end an indented code block you can use the Backspace key to return to the beginning of the line.

## Boolean values and Boolean expressions
Any bit of code that results in a Boolean value is called a Boolean expression. For example, the condition in a conditional statement is always a Boolean expression, and the words condition and Boolean expression can often be used interchangeably.

The result of a Boolean expression can be stored in a variable just like the result of any numerical calculation:

a = 3
condition = a < 5

The Python keywords True and False can also be used directly. In the following example the print command is executed every time, because the value of the condition is True:

condition = True
if condition:
    print("This is printed every time.")

## sqrt function
In the Python math module there is the function sqrt, which calculates the square root of a number. You can use it like so:

from math import sqrt

print(sqrt(9))
This should print out
3.0

For now, it is sufficient to understand that the line from math import sqrt allows us to use the sqrt function in our program.

Note that the square root can also be calculated using power.
sqrt(9) is equivalent to 9 ** 0.5

## Multiple if statements
we don't want two if statements when we are dealing with 1 variable like print the absoute value of a num, it can print twice in worst cases
If you use two separate if statements, both can run → causing duplicate output.

Problem example:

num = -5

if num < 0:
    print(-num)

if num >= 0:
    print(num)

Works fine here, but in some cases (bad conditions) both may trigger.

## lower function
name = name.lower()

