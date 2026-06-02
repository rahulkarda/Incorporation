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

## Return Type Hint
`->` hints the return type — for readability, autocomplete, and static analysis. Not enforced at runtime.

```python
def join(first: int, second: int) -> float:
    return float(first + second)
```

## pass
Placeholder statement — does nothing, but satisfies Python’s requirement for an indented block.

```python
if x > 0:
    pass                # no action yet

def my_function(): pass  # empty function
class Person: pass       # empty class
```
`pass` does nothing. `continue` skips to the next loop iteration.

## Lists
An ordered, mutable collection of values accessed by a single variable.

```python
my_list = []                  # empty list
my_list = [7, 2, 2, 5, 2]

my_list[0]      # 7  — indexing starts at 0
my_list[-1]     # 2  — last item
len(my_list)    # 5

my_list[1] = 3  # mutable — items can be reassigned (unlike strings)
print(my_list)  # [7, 3, 2, 5, 2]
```

## Adding Items
```python
my_list.append(5)        # add to end

my_list.insert(0, 10)    # insert at index 0, shifts everything right
my_list.insert(2, 20)    # insert at index 2
```

## Removing Items
```python
my_list.pop(2)           # remove by index — also returns the removed item
removed = my_list.pop(2)

my_list.remove(2)        # remove first occurrence of value 2
```
`remove` raises an error if the value isn’t found. Guard with `in`:
```python
if 1 in my_list:
    my_list.remove(1)
```

## Sorting
```python
my_list.sort()           # sorts in-place, modifies original
sorted(my_list)          # returns new sorted copy, original unchanged

original = [2, 5, 1, 2, 4]
in_order = sorted(original)   # original stays [2,5,1,2,4]
```

## max, min, sum
```python
my_list = [5, 2, 3, 1, 4]
max(my_list)   # 5
min(my_list)   # 1
sum(my_list)   # 15
```

## Methods vs Functions
- **Methods** — called on the list with `.`: `my_list.append(3)`, `my_list.sort()`
- **Functions** — list passed as argument: `len(my_list)`, `max(my_list)`, `sorted(my_list)`

## List as Argument / Return Value
```python
def median(my_list: list):
    ordered = sorted(my_list)
    return ordered[len(ordered) // 2]   # // for integer index

shoe_sizes = [45, 44, 36, 39, 40]
print(median(shoe_sizes))   # 40
```

Returning a list:
```python
def input_numbers():
    numbers = []
    while True:
        user_input = input(“Integer, empty to exit: “)
        if len(user_input) == 0:
            break
        numbers.append(int(user_input))
    return numbers
```
Functions improve readability and reusability — the same `input_numbers()` can be called for shoe sizes, weights, heights, etc.

## for Loop (Definite Iteration)
`while` = indefinite (runs until condition false). `for` = definite (runs once per item).

```python
for item in my_list:    # cleaner than while + manual index
    print(item)

for character in name:  # works on strings too
    print(character)
```

## range
```python
range(5)         # 0,1,2,3,4         — end is exclusive
range(3, 7)      # 3,4,5,6
range(1, 9, 2)   # 1,3,5,7           — step of 2
range(6, 2, -1)  # 6,5,4,3           — negative step

list(range(2, 7))    # [2,3,4,5,6]   — convert to actual list
```

## Finding Best / Worst in a List
Use a helper variable initialized before the loop, update it on each iteration:

```python
best = initial_value    # depends on what you’re tracking
for item in my_list:
    if item is better than best:
        best = item
# best now holds the result
```

## print() Formatting

Three methods:

```python
# 1. + concatenation — requires same type, cast with str()
print("Hi " + name + " age " + str(age))

# 2. Comma — auto-adds spaces, works with mixed types
print("Hi", name, "age", age)
print("Hi", name, "age", age, sep="")    # no spaces: HiMarkage37
print("Hi", name, "age", age, sep="\n") # each arg on new line
print("Hi ", end=""); print("there!")   # suppress newline: "Hi there!"

# 3. f-strings — most flexible
print(f"Hi {name} age {age}")
```

**f-string format specifiers:**
```python
print(f"{1/3:.2f}")        # "0.33"  — 2 decimal places
print(f"{name:15}")        # left-aligned in 15-char field
print(f"{name:>15}")       # right-aligned in 15-char field
```
F-strings can also be assigned to variables and concatenated with `+`.

## Slicing Strings and Lists
The `[a:b:step]` slice syntax works identically on both strings and lists.

```python
"exemplary"[3:7]           # "mpla"
[3,4,2,4,6,1,2,4,2][3:7]  # [4, 6, 1, 2]

"exemplary"[0:7:2]         # "eepa"   — every 2nd char
[1,2,3,4,5,6,7,8][6:2:-1]  # [7,6,5,4] — reverse step

"exemplary"[::-1]          # "yralpmexe" — reverse entire string
```

## Strings are Immutable
Lists are mutable (items can be reassigned). Strings are not — modifying a character raises `TypeError`.

```python
my_list = [1, 2, 3]
my_list[0] = 10           # OK — list is mutable

my_string = "Hey"
my_string[0] = "a"        # TypeError: 'str' object does not support item assignment
my_string = my_string + "!"  # OK — reassigning the variable to a new string
```

## count and replace
```python
"woodchuck chuck".count("ch")   # 3 — counts non-overlapping occurrences
[1,2,3,1,4,1].count(1)          # 3

"Hi there".replace("Hi", "Hey")             # "Hey there" — replaces all occurrences
"sheila sells".replace("she", "SHE")        # "SHEila sells"

# replace returns a new string — must reassign if you want to keep the change
my_string = my_string.replace("Python", "Java")
```

## isupper()
```python
"XYZ".isupper()   # True  — all uppercase
"Abc".isupper()   # False
```

## Global Variables in Functions (Lists)
The global variable problem applies to lists too — always use parameters, not globals:

```python
def print_reversed(names: list):
    i = len(name_list) - 1   # BUG: uses global name_list, not parameter names
    while i >= 0:
        print(name_list[i])
        i -= 1

name_list = ["Steve", "Jean", "Katherine"]
print_reversed(["Huey", "Dewey", "Louie"])  # still prints name_list!
```
When tests run, code inside `if __name__ == "__main__":` is skipped — so a function referencing a global assigned only in that block will fail entirely during testing.

## Structuring a Larger Project
Build in small sections, verify each part before moving on. Define a `main()` function so helper functions can be tested by commenting out the `main()` call:

```python
def grade(points):
    pass  # implement and test this first

def main():
    all_points = []
    # program logic here

# main()  ← comment out to test helpers in isolation
student_points = 35
print(grade(student_points))
```

**Passing data between functions** — use arguments and return values, never globals:

```python
def input_from_user(how_many: int):
    numbers = []
    for i in range(how_many):
        numbers.append(int(input(f"Number {i+1}: ")))
    return numbers                          # returns data out

def analyze(numbers: list):
    mean = sum(numbers) / len(numbers)
    return f"{len(numbers)} numbers, mean {mean}, min {min(numbers)}, max {max(numbers)}"

def main():
    inputs = input_from_user(5)             # store return value
    analyze(inputs)                         # pass as argument

main()
```

## Implicit None Return
Functions without an explicit `return` implicitly return `None`.

```python
def greet():
    print(“Hello”)

x = greet()   # prints “Hello”
print(x)      # None
```

## String → List Trick
Convert a string to a list to mutate characters (strings are immutable):

```python
name = “peter”
chars = list(name)      # ['p', 'e', 't', 'e', 'r']
chars[0] = “P”
name = “”.join(chars)   # “Peter”
```

Capitalize first letter with slicing:
```python
name = “anne”
name = name[0].upper() + name[1:]   # “Anne”
```