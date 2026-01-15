# Binary Exponentiation : Iterative Method

a <= 10^9, b <= 10^9, M <= 10^9

## Core Idea
Every number b can be written in binary
Example:
b = 13
binary = 1101
And:
a^13 = a^(8 + 4 + 1)
     = a^8 * a^4 * a^1
So instead of multiplying a 13 times, we:
Square a
Use bits of b to decide when to multiply into answer

### Binary representation logic 
For b = 13 (1101):
| Bit | Value | Meaning                 |
| --- | ----- | ----------------------- |
| 1   | 1     | multiply by current `a` |
| 0   | 2     | skip                    |
| 1   | 4     | multiply                |
| 1   | 8     | multiply                |

### Iterative Algorithm (concept)
We maintain:
ans → final result
a → current base power
b → exponent (shrinks)

At each step:
If last bit of b is 1, multiply ans *= a
Square a
Right shift b

### Why (b & 1) works
Binary numbers:
Odd → last bit = 1
Even → last bit = 0
So:
b & 1 == 1 → bit is set

## Code 
long long binExpIter(long long a, long long b, long long M) {
    long long ans = 1;

    while (b) {
        if (b & 1) {
            ans = (ans * a) % M;
        }
        a = (a * a) % M;
        b >>= 1;
    }
    return ans;
}

### Time and Space Complexity
| Metric | Value    |
| ------ | -------- |
| Time   | O(log b) |
| Space  | O(1)     |

