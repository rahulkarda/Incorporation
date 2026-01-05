# Common verdict errors on Coding websites

## MLE (Memory Limit Exceeded)
Due to large memory 

## Runtime errors
Segmentation fault
Undefined behavior

## Compilation time vs Execution time

## TLE (Time Limit Exceeded)

## Compilation error

MLE → space issue
TLE → time issue
RE → crash / illegal operation
CE → syntax / compile issue

## Cheatsheet

### MLE (Memory Limit Exceeded)
Program uses more memory than allowed

Common causes:
Very large arrays / vectors
Infinite data structures (e.g., recursion without base case)
Using int arr[n][n] for big n

Fix:
Use memory-efficient data structures
Prefer static/global arrays over stack
Use vector only when needed


### Runtime Error (RE)
Program crashes while running.

Common reasons:
Segmentation Fault
Accessing invalid index (arr[n])
Dereferencing NULL / invalid pointer
Undefined Behavior
Using uninitialized variables
Integer overflow
Division by zero
Stack overflow (deep recursion)

Fix:
Always check array bounds
Initialize variables
Add base cases in recursion

### Compilation Time vs Execution Time
Compilation Time
Time taken to convert code → executable
Errors here = Compile Error (CE)

Execution Time
Time taken by program to run on test cases
Too slow = TLE
Fast compilation ≠ fast execution

### TLE (Time Limit Exceeded)
Code runs correctly but too slow

Common causes:
Nested loops (O(n²), O(n³))
Inefficient recursion
No pruning / memoization

Fix:
Optimize algorithm (use binary search, hashing, DP)
Reduce complexity
Use fast I/O

### TLE & RE in Recursion
TLE
Too many recursive calls
No memoization

RE
Stack overflow (deep recursion)

Fix:
Convert to DP / iterative
Use memoization
Limit recursion depth