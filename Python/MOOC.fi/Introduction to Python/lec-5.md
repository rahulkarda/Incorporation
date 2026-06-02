# Lecture 5 — Lists & References

## Lists with Different Types
Lists can hold any type — strings, floats, mixed. All list operations work the same way.

```python
names = ["Marlyn", "Ruth", "Paul"]
names.append("David")
names.sort()

measurements = [-2.5, 1.1, 7.5, 14.6, 21.0, 19.2]
mean = sum(measurements) / len(measurements)
```

## Overwriting Parameters & Returning Too Early
Two common function bugs:

**Bug 1 — loop variable shadows parameter name:**
```python
def number_in_list(numbers: list, number: int):
    for number in numbers:        # 'number' overwrites the parameter!
        if number == number:      # always True — comparing to itself
            return True
        else:
            return False

# Fix: rename parameter
def number_in_list(numbers: list, searched_number: int):
    for number in numbers:
        if number == searched_number:
            return True
    return False                  # must be OUTSIDE the loop
```

**Bug 2 — returning too early (inside the loop):**
`return False` inside the loop exits after checking only the first item. Move it outside — you can only confirm absence after checking all items.

**Bug 3 — overwriting a helper variable with the parameter name:**
```python
def unique_numbers(numbers: list):
    numbers = []          # BUG: overwrites the parameter!
    for number in numbers:
        ...

# Fix: use a different name
def unique_numbers(numbers: list):
    numbers_checked = []
    for number in numbers:
        if number in numbers_checked:
            return False
        numbers_checked.append(number)
    return True
```

## Lists within Lists
```python
my_list = [[5, 2, 3], [4, 1], [2, 2, 5, 1]]
my_list[1]      # [4, 1]
my_list[1][0]   # 4
```

Use case — person database (list of lists):
```python
persons = [["Betty", 10, 1.37], ["Peter", 7, 1.25], ["Emily", 32, 1.64]]

for person in persons:
    print(f"{person[0]}: age {person[1]}, height {person[2]}m")
```
> Dictionaries are usually better for structured data like this.

## Matrices
A 2D matrix is a list of lists. Index: `matrix[row][col]`, both start at 0.

```python
m = [[1, 2, 3], [3, 2, 1], [4, 5, 6]]

m[0][1]       # 2 — row 0, col 1
m[1][0] = 10  # modify element

for row in m:           # iterate rows
    print(row)

for row in m:           # iterate all elements
    for element in row:
        print(element)
```

To **modify** elements you need indexes — a simple `for item in list` loop won't let you assign:
```python
for i in range(len(m)):
    for j in range(len(m[i])):
        m[i][j] += 1
```

## Accessing Matrix Rows and Columns
```python
def sum_of_row(matrix, row_no: int):
    return sum(matrix[row_no])

def sum_of_column(matrix, col_no: int):
    col_sum = 0
    for row in matrix:
        col_sum += row[col_no]   # pick same index from each row
    return col_sum

def change_value(matrix, row_no: int, col_no: int, new_value: int):
    matrix[row_no][col_no] = new_value
```

## Game Boards as Matrices
Many games (chess, sudoku, Minesweeper, Battleship) map naturally to 2D grids:

```python
sudoku = [
    [9, 0, 0, 0, 8, 0, 3, 0, 0],
    [0, 0, 0, 2, 5, 0, 7, 0, 0],
    ...
]  # 0 = empty square

def print_grid(sudoku):
    for row in sudoku:
        for square in row:
            print(f" {square}" if square > 0 else " _", end="")
        print()
```

## References
A Python variable doesn't store a value — it stores a **reference** (pointer) to an object in memory. `id()` shows the memory address.

```python
a = [1, 2, 3]
print(id(a))   # e.g. 4538357072

number = 1
print(id(number))  # some address
number += 10
print(id(number))  # different address — a new int object was created
```

- `int`, `float`, `bool`, `str` are **immutable** — reassigning creates a new object
- `list` is **mutable** — contents can change in-place

## Multiple References to the Same List
`b = a` copies the **reference**, not the list. Both variables point to the same list.

```python
list1 = [1, 2, 3, 4]
list2 = list1

list1[0] = 10
list2[1] = 20

print(list1)   # [10, 20, 3, 4]
print(list2)   # [10, 20, 3, 4] — same list!
```

## Copying a List
To get an independent copy, use slice `[:]`:

```python
my_list = [1, 2, 3, 4]
new_list = my_list[:]    # creates a separate copy

my_list[0] = 10
new_list[1] = 20

print(my_list)   # [10, 2, 3, 4]
print(new_list)  # [1, 20, 3, 4]
```

## Lists as Function Parameters
Passing a list to a function passes its **reference** — the function can modify the original list directly.

```python
def add_item(my_list: list):
    my_list.append(10)    # modifies the caller's list, no return needed

a_list = [1, 2, 3]
add_item(a_list)
print(a_list)             # [1, 2, 3, 10]
```

To leave the original untouched, copy inside the function and return:
```python
def add_item(my_list: list) -> list:
    copy = my_list[:]
    copy.append(10)
    return copy
```

## Modifying a List in a Function
`my_list = new_list` inside a function only rebinds the **local variable** — the caller's list is unchanged.

```python
def augment_all(my_list: list):
    new_list = []
    for item in my_list:
        new_list.append(item + 10)
    my_list = new_list    # does NOT affect the original!
```

**Fix option 1** — replace contents in-place with slice assignment:
```python
def augment_all(my_list: list):
    new_list = [item + 10 for item in my_list]
    my_list[:] = new_list    # replaces all items in original list
```

**Fix option 2** — modify by index directly:
```python
def augment_all(my_list: list):
    for i in range(len(my_list)):
        my_list[i] += 10
```

Slice assignment shorthand:
```python
my_list = [1, 2, 3, 4]
my_list[1:3] = [10, 20]   # [1, 10, 20, 4]
my_list[:] = [100, 99]    # replaces everything
```

## Sentinel Values
Initialize tracking variables to the extreme opposite value so the first comparison always updates them:

```python
smallest = float('inf')    # positive infinity — any real number is smaller
biggest = float('-inf')    # negative infinity — any real number is larger
```

## Side Effects of Functions
A function that modifies a list it received as a parameter has a **side effect**. This can cause unexpected bugs elsewhere.

```python
def second_smallest(my_list: list) -> int:
    my_list.sort()       # SIDE EFFECT: sorts the original list!
    return my_list[1]

# Fix: use sorted() which returns a copy, leaving original unchanged
def second_smallest(my_list: list) -> int:
    return sorted(my_list)[1]
```

- `.sort()` — modifies in-place (side effect)
- `sorted()` — returns a new sorted copy (no side effect)

Functions with no side effects are called **pure functions** — preferred style in functional programming.

## Dictionary
Key-value store where items are accessed by key, not index. Keys must be **immutable** (strings, ints — not lists). Values can be any type.

```python
my_dictionary = {}
my_dictionary["apina"] = "monkey"
my_dictionary["banaani"] = "banana"

print(len(my_dictionary))          # 2
print(my_dictionary["apina"])      # "monkey"

# Duplicate key — overwrites old value
my_dictionary["apina"] = "ape"
print(my_dictionary["apina"])      # "ape"

# Using a list as key → TypeError: unhashable type: 'list'
```

`in` checks keys:
```python
if word in my_dictionary:
    print(my_dictionary[word])
else:
    print("not found")
```

Values can be any type — integers, lists, etc.:
```python
results = {"Mary": 4, "Alice": 5, "Larry": 2}
lists = {5: [1, 2, 3], 42: [5, 4, 5, 4, 5]}
```

> Internally uses a **hash table** — keys are hashed to memory locations. Lists are unhashable (mutable), so they can't be keys.

## Traversing a Dictionary
```python
for key in my_dictionary:               # iterate keys only
    print(key, my_dictionary[key])

for key, value in my_dictionary.items():  # iterate key-value pairs
    print(key, value)
```
Keys are processed in insertion order (guaranteed in Python 3.7+).

## Common Dictionary Patterns

**Word count:**
```python
def counts(my_list):
    words = {}
    for word in my_list:
        if word not in words:
            words[word] = 0
        words[word] += 1
    return words
```

**Group items by a property (e.g. first letter):**
```python
def categorize_by_initial(my_list):
    groups = {}
    for word in my_list:
        initial = word[0]
        if initial not in groups:
            groups[initial] = []
        groups[initial].append(word)
    return groups
```
Pattern: check if key exists → initialize if not → update value. 

## Removing from a Dictionary
```python
del staff["David"]          # remove by key — KeyError if not found
staff.pop("David")          # remove + return value — KeyError if not found
staff.pop("Paul", None)     # safe: returns None if key missing
staff.clear()               # remove all entries
```
Never delete from a dict while iterating — use `.clear()` or rebuild the dict.

## Dictionaries for Structured Data
Prefer dicts over lists for named fields — `person["age"]` is clearer than `person[3]`.

```python
person = {"name": "Pippa Python", "height": 154, "weight": 61, "age": 44}

people = [person1, person2, person3]
for person in people:
    print(person["name"])

avg_height = sum(p["height"] for p in people) / len(people)
```

## Tuple
Ordered, **immutable** sequence. Uses `()` instead of `[]`.

```python
point = (10, 20)
point[0]        # 10
point[0] = 15   # TypeError — immutable
```

Tuples can be used as dict keys (lists cannot — unhashable):
```python
points = {}
points[(3, 5)] = "monkey"    # valid
points[[3, 5]] = "monkey"    # TypeError: unhashable type: 'list'
```

Parentheses optional — useful for returning multiple values and unpacking:
```python
def minmax(lst):
    return min(lst), max(lst)

lo, hi = minmax([33, 5, 21, 88])
a, b = b, a   # swap without helper variable
```

`.items()` returns `(key, value)` tuples — that's why `for k, v in d.items()` works.

## chr() — Number to ASCII Character
```python
chr(65)   # 'A'
ord('A')  # 65
```

## enumerate()
Returns `(index, value)` pairs — cleaner than a manual counter:

```python
fruits = ["apple", "banana", "mango"]

for i, fruit in enumerate(fruits):
    print(i, fruit)          # 0 apple / 1 banana / 2 mango

for i, fruit in enumerate(fruits, start=1):
    print(i, fruit)          # 1 apple / 2 banana / 3 mango
```

## Changing item values in matrix
If we need to change item values, we can use two nested for loops that utilize the range function

```python
m = [[1,2,3], [4,5,6], [7,8,9]]

for i in range(len(m)): # using the number of rows in the matrix
    for j in range(len(m[i])): # using the number of items on each row
        m[i][j] += 1

print(m)
```

## Copying list to prevent side effects
row = [1, 2, 3, 4]

m = [row, row[:], row[:]]

m[0][0] = 10

print(m)

## _ usage
```python
for _, value in results.items():
    print(value)
```

### Very short explanation:
* `results.items()` gives `(key, value)` pairs from a dictionary.
* `_` means the key is ignored.
* `value` stores only the dictionary values.
* `print(value)` prints each value.
