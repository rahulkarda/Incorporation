# Lecture 4 — Tools & Functions

## VS Code Setup
Install: Visual Studio Code, Python, VS Code Python plugin, TMC plugin.
In TMC: select **MOOC** as organization, **Python Programming 2026** as course.

## Executing Code
Click the **triangle (▶)** in the upper right to run. If a program gets stuck (waiting for input / infinite loop), press **Ctrl+C** in the terminal to stop it.

## Interactive Python Interpreter
Start in terminal: `python3` (Linux/Mac) or `python` (Windows). Also accessible inside VS Code terminal after running a program.

Executes code line by line as you type — useful for quick checks and testing methods.

```python
>>> "TextYteXt".upper()
'TEXTYTEXT'

>>> t = [1, 2, 3]
>>> for n in t:
...   print(n)
1
2
3

>>> def absolute_value(n):
...   if n < 0: n = -n
...   return n
>>> absolute_value(-7)
7
```
Exit with `quit()`, `exit()`, or **Ctrl+D** (Linux/Mac) / **Ctrl+Z** (Windows).

## dir() — Discover Methods
`dir()` lists all methods available on an object. Ignore dunder methods (`__x__`).

```python
>>> dir("hello")    # shows: lower, upper, find, split, strip, replace, ...
>>> dir([])         # shows: append, pop, reverse, clear, sort, ...

>>> nums = [1, 2, 3, 4, 5]
>>> nums.reverse()  # modifies in-place, returns None
>>> nums.clear()    # empties the list
```

## Case-Insensitive Comparison
```python
if "visual studio code" == mystring.lower():
    print("match!")
```
Convert both sides to the same case before comparing strings.

## Built-in Debugger
1. Click left edge of a line → sets a **breakpoint** (red dot)
2. **Run → Start Debugging → Python File**
3. Execution halts at the breakpoint — inspect **Variables** panel (left side)
4. Click **Step Into (↓)** to advance line by line
5. **Debug Console** tab — evaluate expressions with current variable values
6. Multiple breakpoints supported — blue **▶** resumes to the next one

## Parameters vs Arguments

| Term | Where | Example |
|------|-------|---------|
| **Parameter** | Function definition | `def greet(name):` → `name` |
| **Argument** | Function call | `greet("Emily")` → `"Emily"` |

```python
def greet(name):
    print("Hello there,", name)

def sum(a, b):
    print("Sum is", a + b)

greet("Emily")    # Hello there, Emily
sum(2, 3)         # Sum is 5
```

When `greet("Emily")` is called, the argument `"Emily"` is assigned to the parameter `name` for that execution.

## Function Calls within Functions
Functions can call other functions — no difference between built-in and custom functions.

```python
def greet(name):
    print("Hello there,", name)

def greet_many_times(name, times):
    while times > 0:
        greet(name)
        times -= 1

greet_many_times("Emily", 3)
```

## Error Messages & IndexError
If a test fails with a cryptic message, copy the failing function call into your program and run it directly to see the actual error.

Common cause: `IndexError: string index out of range` — accessing `s[0]` when `s` is an empty string. Guard with:
```python
if len(input_string) > 0:
    print(input_string[0])
```

## Return Value
Functions return values using `return`, which also immediately ends the function.

```python
def my_sum(a, b):
    return a + b

result = my_sum(2, 3)       # store return value
print("Sum:", my_sum(4, 6)) # use directly without storing
```

Early return — `return` with no value just exits the function:
```python
def greet(name):
    if name == "":
        print("???")
        return              # exit early
    print("Hello there,", name)
```

Return value as argument to another function:
```python
def my_sum(a, b):    return a + b
def difference(a, b): return a - b

result = difference(my_sum(5, 2), my_sum(2, 3))  # difference(7, 5) → 2
```
Inner calls execute first, their return values become the outer call's arguments.

`smallest` idiom — return early when condition is met, fall through otherwise:
```python
def smallest(a, b):
    if a < b:
        return a
    return b        # only reached if a >= b
```

## return vs print

```python
def max1(a, b):     # returns value — reusable, storable, chainable
    return a if a > b else b

def max2(a, b):     # only prints — value is lost after function ends
    print(a if a > b else b)
```
Prefer `return`. A function that only `print`s can't be composed with other functions.

## Reversing a String
```python
text = "hello"
text[::-1]                   # "olleh" — slicing (most common)
''.join(reversed(text))      # "olleh" — using reversed()
```

## Argument Types & Type Hints

| Type | Python | Example |
|------|--------|---------|
| Integer | `int` | `23` |
| Float | `float` | `-0.45` |
| String | `str` | `"Peter Python"` |
| Boolean | `bool` | `True` |

Wrong type → `TypeError` at the point of comparison/operation:
```python
print_many_times("Hello", "Emily")
# TypeError: '>' not supported between instances of 'str' and 'int'
```

Type hints — optional documentation, **not enforced** by Python:
```python
def print_many_times(message: str, times: int):
    while times > 0:
        print(message)
        times -= 1

def ask_for_name() -> str:    # -> str hints the return type
    return input("Name? ")
```
Wrong types still run — hints only help readers and static analysis tools.

# pass in Python means:
“Do nothing.”
It’s used as a placeholder when Python expects code syntactically, but you don’t want any action yet.
Example
if x > 0:
    pass

Without pass:

if x > 0:

Error — Python expects an indented block.

Common uses
1. Empty function
def my_function():
    pass
2. Empty loop
while True:
    pass
3. Placeholder during development
class Person:
    pass
Difference from continue
pass → does nothing
continue → skips to next loop iteration

One-liner:
pass is a placeholder statement that performs no action.

## A Python list is a collection of values which is accessed via a single variable name. The contents of the list are written within square brackets. The values contained in the list are called items, or sometimes elements.

The following command creates a new, empty list

my_list = []
whereas this command creates a list with five items in it:

my_list = [7, 2, 2, 5, 2]
Accessing items in a list
The items in a list are indexed in exactly the same way as characters in a string. Indexing starts from zero, and the last index is the length of the list minus 1:

Lists are indexed starting from 0
A single list item can be accessed just like a single character in a string is accessed, with square brackets:

my_list = [7, 2, 2, 5, 2]

print(my_list[0])
print(my_list[1])
print(my_list[3])

print("The sum of the first two items:", my_list[0] + my_list[1])
Sample output
7
2
5
The sum of the first two items: 9

The entire contents of the list can also be printed out:

my_list = [7, 2, 2, 5, 2]
print(my_list)
Sample output
[7, 2, 2, 5, 2]

Unlike strings, lists are mutable, which means their contents can change. You can assign a new value to an item within a list, just like you can assign a new value to a variable:

my_list = [7, 2, 2, 5, 2]
print(my_list)
my_list[1] = 3
print(my_list)
Sample output
[7, 2, 2, 5, 2]
[7, 3, 2, 5, 2]

The function len gives you the number of items in a list:

my_list = [7, 2, 2, 5, 2]
print(len(my_list))
Sample output
5

## Adding items to a list
The append method adds items to the end of a list. It works like this:

numbers = []
numbers.append(5)
numbers.append(10)
numbers.append(3)
print(numbers)
Sample output
[5, 10, 3]

The following example makes use of two separate lists:

numbers = []
shoe_sizes = []

numbers.append(5)
numbers.append(10)
numbers.append(3)

shoe_sizes.append(37)
shoe_sizes.append(44)
shoe_sizes.append(40)
shoe_sizes.append(28)

print("Numbers:")
print(numbers)

print("Shoe sizes:")
print(shoe_sizes)
The item is appended to the list on which the method is called:

Sample output
Numbers:
[5, 10, 3]
Shoe sizes:
[37, 44, 40, 28]

## Adding to a specific location
If you want to specify a location in the list where an item should be added, you can use the insert method. The method adds an item at the specified index. All the items already in the list with an index equal to or higher than the specified index are moved one index further, "to the right":

numbers = [1, 2, 3, 4, 5, 6]
numbers.insert(0, 10)
print(numbers)
numbers.insert(2, 20)
print(numbers)
prints out this:

Sample output
[10, 1, 2, 3, 4, 5, 6]
[10, 1, 20, 2, 3, 4, 5, 6]

## Removing items from a list
There are two different approaches to removing an item from a list:

If the index of the item is known, you can use the method pop.
If the contents of the item are known, you can use the method remove.
So, the method pop takes the index of the item you want to remove as its argument. The following program removes items at indexes 2 and 3 from the list. Notice how the indexes of the remaining items change when one is removed.

my_list = [1, 2, 3, 4, 5, 6]

my_list.pop(2)
print(my_list)
my_list.pop(3)
print(my_list)
Sample output
[1, 2, 4, 5, 6]
[1, 2, 4, 6]

It's useful to remember that the method pop also returns the removed item:

my_list = [4, 2, 7, 2, 5]

number = my_list.pop(2)
print(number)
print(my_list)
Sample output
7
[4, 2, 2, 5]

The method remove, on the other hand, takes the value of the item to be removed as its argument. For example, this program

my_list = [1, 2, 3, 4, 5, 6]

my_list.remove(2)
print(my_list)
my_list.remove(5)
print(my_list)
prints out this:

Sample output
[1, 3, 4, 5, 6]
[1, 3, 4, 6]

The method removes the first occurrence of the value in the list, much like the string function find returns the first occurrence of a substring:

my_list = [1, 2, 1, 2]

my_list.remove(1)
print(my_list)
my_list.remove(1)
print(my_list)
Sample output
[2, 1, 2]
[2, 2]

## If the specified item is not in the list, the remove function causes an error. Just like with strings, we can check for the presence of an item with the in operator:

my_list = [1, 3, 4]

if 1 in my_list:
    print("The list contains item 1")

if 2 in my_list:
    print("The list contains item 2")
Sample output
The list contains item 1

## Sorting lists
The items in a list can be sorted from smallest to greatest with the method sort.

my_list = [2,5,1,2,4]
my_list.sort()
print(my_list)
Sample output
[1, 2, 2, 4, 5]

Notice how the method modifies the list itself. Sometimes we don't want to change the original list, so we use the function sorted instead. It returns a sorted list:

my_list = [2,5,1,2,4]
print(sorted(my_list))
Sample output
[1, 2, 2, 4, 5]

Remember the difference between the two: sort changes the order of the original list in place, whereas sorted creates a new, ordered copy of the list. With sorted we can preserve the original order of the list:

original = [2, 5, 1, 2, 4]
in_order = sorted(original)
print(original)
print(in_order)
Sample output
[2, 5, 1, 2, 4]
[1, 2, 2, 4, 5]

## Maximum, minimum and sum
The functions max and min, short for maximum and minimum, return the greatest and smallest item in a list, respectively. The function sum returns the sum of all items in a list.

my_list = [5, 2, 3, 1, 4]

greatest = max(my_list)
smallest = min(my_list)
list_sum = sum(my_list)

print("Smallest:", smallest)
print("Greatest:", greatest)
print("Sum:", list_sum)
Sample output
Smallest: 1
Greatest: 5
Sum: 15

## Methods vs functions
There are two different ways of processing lists in Python, which can get confusing. For the most part you will use list methods, such as append and sort. They are used with the dot . operator on the list variable:

my_list = []

# method calls
my_list.append(3)
my_list.append(1)
my_list.append(7)
my_list.append(2)

# another method call
my_list.sort()
Some functions are happy to take a list as an argument. Above we saw the functions max, min, len and sorted do just that:

my_list = [3, 2, 7, 1]

# function calls take the list as an argument
greatest = max(my_list)
smallest = min(my_list)
length = len(my_list)

print("Smallest:", smallest)
print("Greatest:", greatest)
print("Length of the list:", length)

# another function call 
# the list itself is an argument, the function returns a sorted copy
in_order = sorted(my_list)
print(in_order)
Sample output
Smallest: 1
Greatest: 7
Length of the list: 4
[1, 2, 3, 7]

## A list as an argument or a return value
Just like the built-in functions above, our own functions can also take a list as an argument and produce a list as a return value. The following function works out the central value in an ordered list, also called the median value:

def median(my_list: list):
    ordered = sorted(my_list)
    list_centre = len(ordered) // 2
    return ordered[list_centre]
The function creates an ordered version of the list given as an argument and returns the item in the very middle. Notice the integer division operator // used here. The index of a list should always be an integer.

The function works like this:

shoe_sizes = [45, 44, 36, 39, 40]
print("The median of the shoe sizes is", median(shoe_sizes))

ages = [1, 56, 34, 22, 5, 77, 5]
print("The median of the ages is", median(ages))
Sample output
The median of the shoe sizes is 40
The median of the ages is 22

A function can also return a list. The following function asks the user to type in integers and returns the input as a list:

def input_numbers():
    numbers = []
    while True:
        user_input = input("Please type in an integer, leave empty to exit: ")
        if len(user_input) == 0:
            break
        numbers.append(int(user_input))
    return numbers
The function makes use of a helper variable numbers, which is a list. All the numbers typed in by the user are added to the list. When the loop is exited from, the function returns the list with the statement return numbers.

Calling the function like this

numbers = input_numbers()

print("The greatest number is", max(numbers))
print("The median of the numbers is", median(numbers))
could print this, for example:

Sample output
Please type in an integer, leave empty to exit: 5
Please type in an integer, leave empty to exit: -22
Please type in an integer, leave empty to exit: 4
Please type in an integer, leave empty to exit: 35
Please type in an integer, leave empty to exit: 1
Please type in an integer, leave empty to exit:
The greatest number is 35
The median of the numbers is 4

This small example demonstrates one of the most important uses of functions: they can help you divide your code into smaller, easily understandable and logical wholes.

Of course the same functionality could be achieved without writing any of our own functions:

numbers = []
while True:
    user_input = input("Please type in an integer, leave empty to exit: ")
    if len(user_input) == 0:
        break
    numbers.append(int(user_input))

ordered = sorted(numbers)
list_centre = len(ordered) // 2
median = ordered[list_centre]

print("The greatest number is", max(numbers))
print("The median of the numbers is", median)
In this version, following the programming logic is more difficult, as it is no longer clear which commands are a part of which functionality. The code fulfils the same purposes - reading in input, calculating the median value, and so on - but the structure is less clear.

Organising your code into separate functions will improve you program's readability, but also make it easier to handle logical wholes. This in turn helps you verify that the program works as intended, as each function can be tested separately.

Another important use for functions is making code reusable. If you need to achieve some functionality multiple times in your program, it is a good idea to create your own function and name it appropriately:

print("Shoe sizes:")
shoe_sizes = input_numbers()

print("Weights:")
weights = input_numbers()

print("Heights:")
heights = input_numbers()

## There are many more ways to use lists in Python. The Python documentation is a good place to start if you want to know more.

## Definite iteration
You can use a while loop to go through the items in a list, just like we used while loops to go through strings. The following program prints out the items in the list, each on a separate line:

my_list = [3, 2, 4, 5, 2]

index = 0
while index < len(my_list):
    print(my_list[index])
    index += 1
Sample output
3
2
4
5
2

This obviously works, but it is a rather complicated way of going through a list, as you have to use a helper variable index to remember which item in the list you're at. Fortunately, Python offers a more intuitive way of traversing through lists, strings and other similar structures.

The for loop
When you want to go through some ready collection of items, the Python for loop will do this for you. For instance, the loop can go through all items in a list from first to last.

When using a while loop the program doesn't "know" beforehand how many iterations the loop will perform. It will repeat until the condition becomes false, or the loop is otherwise broken out of. That is why it falls under indefinite iteration. With a for loop the number of iterations is determined when the loop is set up, and so it falls under definite iteration.

The idea is that the for loop takes the items in the collection one by one and performs the same actions on each. The programmer does not have to worry about which item is being handled when. The syntax of the for loop is as follows:

for <variable> in <collection>:
    <block>
The for loop takes an item in the collection, assigns it to the variable, processes the block of code, and moves on to the next item. When all items in the collection have been processed, execution of the program continues from the line after the loop.

## The following program prints out all the items in a list using a for loop:

my_list = [3, 2, 4, 5, 2]

for item in my_list:
    print(item)
Sample output
3
2
4
5
2

## Compared to the example at the beginning of this section, the structure is much easier to understand. A for loop makes straightforward traversal through a collection of items very simple.

The same principle applies to characters in a string:

name = input("Please type in your name: ")

for character in name:
    print(character)
Sample output
Please type in your name: Grace
G
r
a
c
e

## The function range
Often you know how many times you want to repeat a certain bit of code. You might, for example, wish to go through all the numbers between 1 and 100. The range function plugged into a for loop will do this for you.

There are a few different ways to call the range function. The simplest way is to give the function just one argument, which signifies the end-point of the range. The end-point itself is excluded, just like with string slices. In other words, the function call range(n) provides a loop with a range from 0 to n-1:

for i in range(5):
    print(i)
Sample output
0
1
2
3
4

With two arguments, the function will return a range between the two numbers. The function range(a,b) provides a range starting from a and ending at b-1:

for i in range(3, 7):
    print(i)
Sample output
3
4
5
6

Finally, with a third argument you can also specify the size of the step the range takes between each value. The function call range(a, b, c) provides a range starting from a, ending at b-1, and changing by c with every step:

for i in range(1, 9, 2):
    print(i)
Sample output
1
3
5
7

A step can also be negative. Then the range will be in reversed orded. Notice the first two arguments are also flipped here:

for i in range(6, 2, -1):
    print(i)
Sample output
6
5
4
3

## From a range to a list
The function range returns a range object, which in many ways behaves like a list, but isn't actually one. If you try printing out the value the function returns, you will only see a description of a range object:

numbers = range(2, 7)
print(numbers)
Sample output
range(2, 7)

The function list will convert a range into a list. The list will contain all the values that are in the range. The Advanced Course in Programming course, which follows this one, will shed more light on this subject.

numbers = list(range(2, 7))
print(numbers)
Sample output
[2, 3, 4, 5, 6]

## A reminder of the demands of the automatic tests
So far, when the exercises have asked you to write functions, the templates have looked like this:

# Write your solution here
# You can test your function by calling it within the following block
if __name__ == "__main__":
    sentence = "it was a dark and stormy python"
    print(first_word(sentence))
    print(second_word(sentence))
    print(last_word(sentence))
From now on there will be no more reminders in the templates to use the if __name__ == "__main__" block. However, the automatic tests will still demand its use, so you will have to add the block yourself when you test your function within the main function of your program.

NB: some exercises, like the Palindromes exercise coming up in this section, expect you to also write code which calls the function you wrote. This code should not be placed within an if __name__ == "__main__" block. The automatic tests will not execute any code within that block, so your solution will not be complete if you place your function calls there.

## 