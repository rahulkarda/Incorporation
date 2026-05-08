# Lecture 1 — Python Fundamentals

## Python: Interpreted & Compiled
CPython: code is first **compiled to bytecode** (`.pyc`), then **interpreted by the PVM**.

**JIT (Just-In-Time Compilation):** Compiles to machine code at runtime.
- CPython does NOT use JIT
- PyPy → uses JIT (faster for long-running programs)
- Numba → JIT for specific functions (numerical code)

Python is also ideal for scripting — simple syntax, fast to write, powerful standard library.

## Platform Independence
Python runs on the PVM using bytecode, not directly on hardware → platform independent.

## Operators & Data Types
Result type follows operand type. One exception: `/` always returns `float`.

```python
x, y = 3, 2
x / y    # 1.5 — always float, even int / int
x // y   # 1   — integer division, floors down
```

## Type Conversion
```python
str(100)                           # int → str
int(input("Year of birth: "))      # str → int
float(input("Height: "))           # str → float
```

`*` with strings = repetition: `"abc" * 2 → "abcabc"`

## Input & Variables
```python
year = int(input("Year: "))
sum += number       # shorthand for sum = sum + number
name = name.lower() # string method — converts to lowercase
```

## print()
```python
print("Result: " + str(result))    # concatenation (same type required)
print("Result is", result)         # comma: auto-adds space, works with mixed types
print(f"Result is {result}")       # f-string: most flexible (Python 3.6+)
print(f"Hi {name}, age {age}.")    # multiple vars in one f-string
print()                            # empty line
print("a", end="")                 # suppress newline at end
```
Prefer f-strings. Comma notation can cause subtle issues.

## Conditionals
```python
if age > 17:          # colon required — missing colon → SyntaxError
    print("Adult")    # indented block (Tab)
elif age == 17:
    print("Just 17")
else:
    print("Minor")
```
- Indentation defines the block
- Use `if/elif/else` for mutually exclusive conditions — separate `if`s can double-trigger

## Boolean Values
```python
condition = a < 5     # stores True/False
if condition:
    print("yes")

condition = True
if condition:
    print("This always runs")
```

## Math Module
```python
from math import sqrt
sqrt(9)    # 3.0
9 ** 0.5   # equivalent to sqrt
```
