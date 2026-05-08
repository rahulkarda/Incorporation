# Lecture 2 — Concepts & Control Flow

## Core Terminology

| Term | Meaning |
|------|---------|
| **Statement** | Executes something: `print("hi")`, `x = 2` — can span multiple lines |
| **Block** | Group of consecutive statements at the same indent level |
| **Expression** | Evaluates to a value: `2 + 4`, `3 * x + x**2` |
| **Function** | Reusable code called with arguments: `print("arg")` |
| **Data type** | Characteristic of a value: `str`, `int`, `float` |
| **Syntax** | Rules for writing valid code |

```python
print(type("Anna"))   # <class 'str'>
print(type(100))      # <class 'int'>
```

The main block of a Python program must always be at the leftmost edge of the file (no indentation).

## Debugging
- **Syntax bug:** broken rules → error on a specific line
- **Logic bug:** valid syntax but wrong output → harder to find

Strategies:
- Add `print()` statements to inspect values at key points
- Hard-code test inputs to skip retyping each run
- **Python Tutor** — visualise code execution step by step (great for beginners)

```python
x = 10
y = 0
result = x / y    # ZeroDivisionError: integer division or modulo by zero
```

## Number Formatting
```python
n = 1/3
print(f"{n:.2f}")    # 2 decimal places — banker's rounding (round-half-to-even)
num = int(num)       # remove fractional part — floors (truncates), does NOT round
```

## len & int()
```python
len("hello")    # 5 — number of characters (includes spaces)
int(8.99)       # 8 — always floors toward zero
```

## Conditionals
```python
if x > 0:
    print("positive")
elif x == 0:
    print("zero")
else:
    print("negative")
```
- `else` cannot exist without `if`
- Parity check: `num % 2 == 0` → even

## Comparison Operators
Work on strings (alphabetical order) — only reliable with same case and standard a–z / A–Z.

**Chained comparison:**
```python
if 10 <= number <= 20:    # equivalent to number >= 10 and number <= 20
    print("in range")
```

## Logical Operators
`and`, `or`, `not` (also called Boolean operators)
```python
if number > 0 and number % 2 == 0:
    print("positive even")
```

## Nested Conditionals
```python
if number > 0:
    if number % 2 == 0:
        print("positive even")
    else:
        print("positive odd")
else:
    print("non-positive")
```
Nested `if` and combined `and`/`or` can achieve the same result — pick whichever is more readable.

## Loops
```python
while True:
    code = input("PIN: ")
    if code == "1234":
        break    # exits the loop
```
Always ensure a way to exit — otherwise → infinite loop. `break` exits immediately.

## String Concatenation in Loops
```python
codes = ""
while True:
    code = input("PIN: ")
    codes += code + ", "
```
Initialize to an empty string `""` before the loop, then build it up with `+=`.
