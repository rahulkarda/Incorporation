# How to Calculate Time Complexity In Recursion

Trick 1: Recursion Tree
Height = recursion depth
Nodes = total calls
TC = nodes × work per node

Trick 2: Count Branching
Branching	Complexity
1 call	        O(n)
2 calls	        O(2ⁿ)
k calls	        O(kⁿ)

Trick 3: Output Size Rule
If recursion prints/stores results,
Time ≥ Output size

Example:
Subsets → 2^n
Permutations → n!

### Complexity of some common Recursion based problems
| Problem           | Time       | Space    |
| ----------------- | ---------- | -------- |
| Factorial         | O(n)       | O(n)     |
| Binary Search     | O(log n)   | O(log n) |
| Fibonacci (naive) | O(2ⁿ)      | O(n)     |
| Merge Sort        | O(n log n) | O(n)     |
| Subsets           | O(2ⁿ)      | O(n)     |
| Permutations      | O(n!)      | O(n)     |
| Tree DFS          | O(n)       | O(h)     |

### Space Complexity
| Problem       | Space          |
| ------------- | -------------- |
| Factorial     | O(n)           |
| Binary Search | O(log n)       |
| Merge Sort    | O(n)           |
| Backtracking  | O(n)           |
| DP recursion  | O(n) or O(n×m) |

