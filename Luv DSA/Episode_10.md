# Time Complexity Analysis and Constraints

## Practical rule (use in contests):
Operations	Result
≤ 10⁷ : Safe
10⁷ – 10⁸ : Borderline
≥ 10⁸ : TLE likely

n = 10⁵ → O(n log n) max
n = 10⁴ → O(n²) maybe
n = 10⁶ → O(n) only

| Pattern           | Complexity | Use Case           |
| ----------------- | ---------- | ------------------ |
| Single loop       | O(N)       | Array traversal    |
| Nested loop       | O(N²)      | Small N only       |
| Binary Search     | O(log N)   | Sorted / monotonic |
| Sorting           | O(N log N) | Preprocessing      |
| Two pointers      | O(N)       | Pairs / subarrays  |
| Sliding window    | O(N)       | Subarray problems  |
| Hashing           | O(N) avg   | Frequency / lookup |
| Stack (amortized) | O(N)       | Next greater       |

## FAMOUS OPTIMIZATION TRICKS
Prime check
i * i <= n   →   O(√n)

Prefix Sum
O(N × Q) → O(N + Q)

Sieve of Eratosthenes
O(N log log N)

Two Pointers
O(N²) → O(N)

Sliding Window
Subarrays in O(N)

Hashing
Nested loops → O(N)

## Space Complexity 
| Space      | Meaning         | Example        |
| ---------- | --------------- | -------------- |
| O(1)       | Constant        | sum, count     |
| O(N)       | Linear          | array, vector  |
| O(N²)      | 2D matrix       | grid, DP table |
| O(log N)   | Recursion stack | binary search  |
| O(N log N) | Tree recursion  | mergesort      |
| O(V + E)   | Graph           | adjacency list |

## FAMOUS SPACE TRICKS
In-place algorithm
No extra memory → O(1)

Examples:
Reverse array
Two pointers

Prefix sum array
Extra space = O(N)
Trade space for time.

Hashing
Space = O(N)
Faster lookup.

Recursion
Space = recursion depth
Binary search -	O(log N)
DFS (worst) -	O(N)

Stack (monotonic)
Each element stored once → O(N)

## IN-PLACE vs NOT
| Algorithm   | Extra Space |
| ----------- | ----------- |
| Bubble sort | O(1)        |
| Quick sort  | O(log N)    |
| Merge sort  | O(N)        |
| Heap sort   | O(1)        |

### “In space” = extra memory used

