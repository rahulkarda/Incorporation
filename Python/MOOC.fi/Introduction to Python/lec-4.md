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
