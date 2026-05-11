# Lecture 3 — Loops & Strings

## while Loop
```python
while <condition>:
    <block>
```
Three required components:
1. **Initialisation** — set iterator variable before the loop
2. **Condition** — checked before each iteration
3. **Update** — modify variable each iteration (forgetting this → infinite loop)

```python
number = int(input("Enter a number: "))
while number != 10:
    print(number)
    number += 2
```
Think about all possible inputs — odd numbers or numbers > 10 here never hit `10`, causing an infinite loop.

## Hard-Coding Test Values
```python
limit = 8    # int(input("Upper limit"))
```
Comment out `input()` and substitute a fixed value while testing. Swap back when done.

## Building Strings
```python
words = "pride"
words += ", prejudice"
words += " and python"

verdict = "You received "
verdict += f"grade {grade} "
verdict += f"from {course}"
```

## String Operations
```python
"ex" + "ample"    # "example"              — concatenation
"banana" * 3      # "bananabananabanana"   — repetition
```

## String Length & Indexing
```python
s = "hello"
len(s)       # 5
s[0]         # 'h'  — first char (indexing starts at 0)
s[-1]        # 'o'  — last char (negative = from end)
s[-2]        # 'l'  — second-to-last
```
- Last char is at `len(s) - 1`, NOT `len(s)` → that causes `IndexError: string index out of range`
- Length includes whitespace: `len("bye bye") == 7`

## Iterating Over a String
```python
index = 0
while index < len(s):
    print(s[index])
    index += 1
```

## Slicing
```python
s = "presumptious"
s[0:3]    # "pre"      — includes index 0,1,2; excludes 3
s[4:10]   # "umptio"
s[:3]     # "pre"      — from start
s[4:]     # "umptious" — to end
s[2:25]   # no error, slice stops at the end of string
```
Interval `[a:b]` is **half-open**: includes `a`, excludes `b`. Length = `b - a`.

Underline trick:
```python
s = input("Enter string: ")
print(s)
print("-" * len(s))
```

## Searching Substrings
```python
"es" in "test"        # True  — 'in' returns bool
"ets" in "test"       # False
"test".find("es")     # 1   — returns first index
"test".find("xyz")    # -1  — not found
```
- `in` → returns `bool` (exists or not)
- `.find()` → returns index or `-1`

`find()` is a **string method** (called on the object with `.`), unlike standalone functions.

## break
Stops the loop immediately. Prefer it when the exit condition appears once and the variable doesn't need pre-initialization.

```python
# with break — cleaner
sum = 0
while True:
    number = int(input("Number, -1 to exit: "))
    if number == -1:
        break
    sum += number

# without break — needs pre-init, condition repeated twice
sum = 0
number = 0
while number != -1:
    number = int(input("Number, -1 to exit: "))
    if number != -1:
        sum += number
```

`break` and a loop condition can also work together:
```python
sum = 0
while sum <= 100:
    number = int(input("Number, -1 to exit: "))
    if number == -1:
        break
    sum += number
```

## continue
Skips the rest of the current iteration and jumps back to the loop condition.

```python
sum = 0
while True:
    number = int(input("Number, -1 to exit: "))
    if number == -1:
        break
    if number >= 10:
        continue    # skip numbers >= 10
    sum += number
```

## Nested Loops
Loops can be nested inside other loops. `break` and `continue` only affect the **innermost** loop they are in.

```python
while True:
    number = int(input("Number: "))
    if number == -1:
        break
    while number > 0:
        print(number)
        number -= 1
```

## Helper Variables
Use a separate helper variable for each loop. In nested loops, re-initialize the inner variable at the start of each outer iteration.

```python
number = int(input("Number: "))
while number > 0:
    i = 0                        # re-init each outer iteration
    while i < number:
        print(f"{i} ", end="")
        i += 1
    print()
    number -= 1
```
Output for input `5`: `0 1 2 3 4` / `0 1 2 3` / `0 1 2` / `0 1` / `0`

## Defining Functions
```python
def message():                       # header: def + name + () + colon
    print("This is my function!")    # body: indented block
```
The body only runs when the function is **called**. A function can be called multiple times.

## Main Function & `if __name__`
All code outside function definitions runs as the main program. On this course, test calls must go inside an `if __name__` block so automatic tests can ignore them:

```python
def greet():
    print("Hi!")

if __name__ == "__main__":
    greet()    # test calls go here
```

## Function Arguments
```python
def hello(target):       # 'target' is a parameter (in definition)
    print("Hello", target)

hello("Emily")           # "Emily" is an argument (in call)

name = "Alan"
hello(name)              # passes value of 'name' as argument
```
**Parameter** = variable in function definition. **Argument** = value passed in the call.

Test functions with edge cases: zero, negatives, floats, empty strings.

## Global Variables in Functions
Avoid using global variables inside functions — causes subtle bugs.

```python
name = "Betty"    # global variable

def hello(given_name):
    print("Hello", name)    # BUG: uses global 'name', not the parameter

hello("Steve")    # prints "Hello Betty", not "Hello Steve"
```
Always pass data into functions via parameters, not globals.

