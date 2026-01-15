# Binary Exponentiation : Recursive Method

## Goal
Compute:
a^b (mod M) in O(log b) time
a <= 10^9, b <= 10^9, M <= 10^9

## Core Idea
Define a recursive function `f(a, b)`:
### Base Case
b = 0  
⇒ f(a, b) = 1

### Recursive Step
res = f(a, ⌊b / 2⌋)

### Result Construction
- If **b is even**:
f(a, b) = res × res
- If **b is odd**:
f(a, b) = a × res × res
(All operations are taken modulo M)

## Why It Works
At every step, the exponent is halved, so the depth of recursion is : O(log b)
This makes Binary Exponentiation extremely efficient for large powers

## Time Complexity
O(log b)

## Space Complexity
O(log b) — due to recursion stack

## Use Cases
- Modular exponentiation
- Cryptography (RSA, Diffie-Hellman)
- Fast power computation
- Competitive programming

### Recursive Code
#include <bits/stdc++.h>
using namespace std;
const int M = 1e9+7;
long long binExpRecur(long long a, long long b){
    if(b == 0) return 1;
    long long res = binExpRecur(a, b/2);
    res = (res * res) % M;
    if(b & 1){
        res = (a * res) % M;
    }
    return res;
}
int main(){
    int a = 2, b = 13;
    cout << binExpRecur(a, b);
}

### Example
2^13
→ 2 * (2^6)^2
→ solved in log₂(13) ≈ 4 recursive steps

### Time & Space
| Type  | Complexity                 |
| ----- | -------------------------- |
| Time  | O(log b)                   |
| Space | O(log b) (recursion stack) |

### Why better than loop?

Loop = O(b)
Binary exp = O(log b) → extremely fast for large powers