# Notes

## Typecasting
In Python, * with strings means repetition, not multiplication
"abc" * 2 → "abcabc"

name = int(input("Enter a number: "))

## Number formatting
n = 1/3

print(f"{n:.2f}") # prints only 2 decimal values

.2f uses rounding to nearest value
Python typically follows “round half to even” (banker’s rounding) internally

## Remove fractional part
num = int(num)

## Statement
A statement is a part of the program which executes something. It often, but not always, refers to a single command.

For example, print("Hi!") is a statement which prints out a line of text. Likewise, number = 2 is a statement which assigns a value to a variable.

A statement can also be more complicated. It can, for instance, contain other statements. The following statement spans three lines:

if name == "Anna":
    print("Hi!")
    number = 2
In the above case there are two statements (a print statement and an assignment statement) within a conditional statement.

## Block
A block is a group of consecutive statements that are at the same level in the structure of the program. For example, the block of a conditional statement contains those statements which are executed only if the condition is true.

if age > 17:
    # beginning of the conditional block
    print("You are of age!")
    age = age + 1
    print("You are now one year older...")
    # end of the conditional block

print("This here belongs to another block")
In Python blocks are expressed by indenting all code in the block by the same amount of whitespace.

NB: the main block of a Python program must always be at the leftmost edge of the file, without indentation:

# this program will not work because it is not written at the leftmost egde of the file
  print("hello world")
  print("this program is not very good...")

## Expression
An expression is a bit of code that results in a determined data type. When the program is executed, the expression is evaluated so that it has a value that can then be used in the program.

2 + 4 + 3 =	9

Because all expressions have a type, they can be assigned to variables:

# the variable x is assigned the value of the expression 1 + 2
x = 1 + 2
Simple expressions can be assembled together to form more complicated expressions, for example with arithmetic operations:

# the variable y is assigned the value of the expression '3 times x plus x squared'
y = 3 * x + x**2

## Function
A function executes some functionality. Functions can also take one or more arguments, which are data that can be fed to and processed by the function. Arguments are sometimes also referred to as parameters. There is a technical distinction between an argument and a parameter, but the words are often used interchangeably. For now it should suffice to remember that both terms refer to the idea of some data passed to the function.

A function is executed when it is called. That is, when the function (and its arguments, if any) is mentioned in the code. The following statement calls the print function with the argument "this is an argument":

print("this is an argument")

## Data type
Data type refers to the characteristics of any value present in the program. In the following bit of code the data type of the variable name is string or str, and the data type of the variable result is integer or int:

name = "Anna"
result = 100

You can use the function type to find out the data type of any expression. An example of its use:

print(type("Anna"))
print(type(100))
Sample output
<class 'str'>
<class 'int'>

## Syntax
Similarly to natural languages, the syntax of a programming language determines how the code of a program should be written. Each programming language has its own specific syntax.

The syntax of Python specifies, among other things, that the first line of an if statement should end in a colon character, and the block of the statement should be indented:

if name == "Anna":
    print("Hi!")
If the syntactic rules of the programming language are not followed, there will be an error:

if name == "Anna"
    print("Hi!")
Sample output
  File "test.py", line 1
    if name == "Anna"
                    ^
SyntaxError: invalid syntax

## Debugging
If the syntax of the program is correct but the program still doesn't function as intended, there is a bug in the program.

Bugs manifest in different ways. Some bugs cause an error during execution. For example, the following program

x = 10
y = 0
result = x / y

print(f"{x} divided by {y} is {result}")
causes this error:

Sample output
ZeroDivisionError: integer division or modulo by zero on line 3
The problem here is mathematical in nature: division by zero is not allowed, and this halts the execution of the program.

Errors during execution are usually rather easy to fix, because the error message states the line of code causing the error. Of course the actual reason for the bug might be somewhere quite different than the line of code causing the error.

Sometimes a bug in the program is revealed because the result the code produces is wrong. Discovering and locating this type of bug can be challenging. In the programming exercises on this course the tests are usually intended to reveal bugs of this type. Before a bug can be fixed, its cause must first be located.

Programming jargon refers to discovering the causes of bugs as debugging. It is an extremely important skill in any programmer's toolbox. Professional programmers often spend more time debugging than writing fresh code.

A simple yet effective way of debugging a program is adding debugging print statements to your code. Verifying the results of your code with print commands gives a quick confirmation the code does what you want it to do.

Debugging usually means running the program multiple times. It can come in handy to temporarily "hard-code" the problematic input, instead of asking the user for input each time. In this case hard-coding could look like this:

## len function
The function len can be used to find out the length of a string, among other things. The function returns the number of characters in a string.

## float to int
Notice the function always rounds down, and not according to the rounding rules in mathematics. This is an example of a floor function.

Sample output
Please type in a temperature: 8.99
The temperature is 8.99
...and rounded down it is 8

## More conditionals
NB: there can never be an else branch without an if branch before it. The if-else construction as a whole forms a single conditional statement.

The following example checks whether a number given by the user is even or not. Parity can be checked with the modulo operator %, which produces the remainder of an integer division operation. When divided by two, if the remainder is zero, the number is even. Otherwise the number is odd.

## Alternative branches using the elif statement
A conditional statement can be added to with an elif branch. It is short for the words "else if", which means the branch will contain an alternative to the original condition. Importantly, an elif statement is executed only if none of the preceding branches is executed.

In the above example there are three alternative branches, exactly one of which will always be executed. However, there is no limit to the number of elif branches a conditional statement can contain, and the else branch is not mandatory.

## Comparison Operator
Python comparison operators can also be used on strings. String a is smaller than string b if it comes alphabetically before b. Notice however that the comparison is only reliable if

the characters compared are of the same case, i.e. both UPPERCASE or both lowercase
only the standard English alphabet of a to z, or A to Z, is used.

## chained comparison 
if 10 <= number <= 20:
    print("Number is between 10 and 20")

Python lets you chain comparisons like a <= x <= b for cleaner range checks

## Logical Operators
Especially in programming, logical operators are often called Boolean operators.

Simplified combined conditions
The condition x >= a and x <= b is a very common way of checking whether the number x falls within the range of a to b. An expression with this structure works the same way in most programming languages.

Python also allows a simplified notation for combining conditions: a <= x <= b achieves the same result as the longer version using and. This shorter notation might be more familiar from mathematics, but it is not very widely used in Python programming, possibly because very few other programming languages have a similar shorthand.

## Nested conditionals
Conditional statements can also be nested within other conditional statements. For example, the following program checks whether a number is above zero, and then whether it is odd or even:

number = int(input("Please type in a number: "))

if number > 0:
    if number % 2 == 0:
        print("The number is even")
    else:
        print("The number is odd")
else:
    print("The number is negative or zero")

With nested conditional statements it is crucial to get the indentations right. Indentations determine which branches are linked together. For example, an if branch and an else branch with the same amount of whitespace are determined to be branches of the same conditional statement.

The same result can often be achieved using either nested conditional statements or conditions combined with logical operators. The example below is functionally no different from the example above, in the sense that it will print out the exactly same things with the same inputs:

number = int(input("Please type in a number: "))

if number > 0 and number % 2 == 0:
    print("The number is even")
elif number > 0 and number % 2 != 0:
    print("The number is odd")
else:
    print("The number is negative or zero")
Neither approach is intrinsically better than the other, but in different situations one or the other may seem more logical. In this particular example most people tend to find the first version with nesting to be more intuitive.

## Loops 
We have now covered conditional structures in some detail. Another central technique in programming is repetition, or iteration. Together these form the fundamental control structures any programmer must master. They are called control structures because essentially they allow you to control which lines of code get executed when. While conditional structures allow you to choose between sections of code, iteration structures allow you to repeat sections of code. They are often called loops because they allow the program to "loop back" to some line that was already executed before. The process of executing one repetition of a loop is also referred to as an iteration of the loop.

With loops, it is crucial that there is always a way to exit the loop at some point in the code, otherwise the repetition could go on forever. 
break command is executed, which exits the loop and execution continues from the first line after the while block.

## Concatenating strings with the + operator
A similar idea of incrementation works with string variables as well. The program could, for instance, keep track of all the PIN codes the user typed in:

codes = ""
attempts = 0

while True:
    code = input("Please type in your PIN: ")
    attempts += 1
    codes += code + ", "
    # ...


The helper variable is initialized to an empty string, that is, a string with no characters in it:

codes = ""
With each iteration the string gets longer, as the code the user typed in is added, along with a comma:

    code = input("Please type in your PIN: ")
    codes += code + ", "
If the user types in the codes 1111 2222 1234, at the end of the program's execution the value of codes would be

Sample output
1111, 2222, 1234,