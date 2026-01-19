# Modular Multiplicative Inverse : Modular Arithmetic for Division

## Modular Arithmetic: Division Under Modulo
Direct division does not work in modular arithmetic

(A / B) % M != ((A % M) / (B % M)) % M

## Correct Way (Using Modular Inverse)
Division under modulo M is defined as multiplication by the modular inverse

(A / B) % M = (A * B^(-1)) % M

Where:
- B^(-1) is the modular multiplicative inverse of B under modulo M
- The inverse exists only if:
  gcd(B, M) = 1

## Expanded Formula
(A / B) % M  
= (A % M * B^(-1) % M) % M

## Key Notes
- Modular inverse can be computed using:
  - Fermat’s Little Theorem (when M is prime):
    B^(-1) = B^(M-2) % M
  - Extended Euclidean Algorithm (for non-prime M)
- Never perform direct division when using modulo

## Example#
A = 10  
B = 3  
M = 7  

Step 1:  
B^(-1) % M = 5  

Step 2:  
(10 * 5) % 7 = 1

## Rules
A * B = 1 (B is Multiplicative Inverse)
(A * B ) % M = 1 (B is Modular Multiplicative Inverse) [1<=B<=M-1]

## Approach
## Constraints
The modular inverse exists only if:
gcd(A, M) = 1

If:
Loop B = 1 to M - 1  
(A * B) % M = 1  

Then:
B is the Modular Multiplicative Inverse (MMI) of A modulo M

## Time Complexity 
Finding MMI of A modulo M takes : O(M)

## Fermat’s Little Theorem (Modular Inverse)

## Statement
If:
M is a prime number
gcd(A, M) = 1

Then:
A^(M-1) % M = 1

## Modular Inverse Using Fermat’s Theorem
From the theorem:
A^(M-1) % M = 1

Multiply both sides by A^(-1):
A^(M-2) % M = A^(-1) % M

So the modular inverse of A under modulo M is:
A^(-1) % M = A^(M-2) % M

## Final Formula
(A / B) % M  
= (A * B^(M-2)) % M

(Valid only when M is prime)

## Time Complexity
Modular exponentiation: O(log M)

## Code
#include <bits/stdc++.h>
using namespace std;

const int M = 1e9 + 7;

int binexp(int a, int b, int m) {
    long long result = 1;

    while (b > 0) {
        if (b & 1) {
            result = (result * a) % m;
        }
        a = (1LL * a * a) % m;
        b >>= 1;
    }

    return result;
}

int main() {
    // Modular inverse of 2 under modulo M
    cout << binexp(2, M - 2, M);
}

### Time & Space Complexity
Time: O(log M)
Space: O(1)

## Problem
There are N children and K toffees
Each child can get at most 1 toffee
Count the number of ways to distribute toffees
M = 1e9+7, calculate ans%M
N<=10^6, K < N < 10^6, Q<=10^5

### Approach
Number of ways = nCk
Because you are choosing K children out of N

nCk = n! / (k! * (n-k)!)
Since division is not allowed under modulo, we use modular inverse.
nCk % M = fact[n] * inv(fact[k]) % M * inv(fact[n-k]) % M

### Why Precompute Factorials?
Constraints:
N ≤ 10^6

Precompute factorials in O(N)
Each nCk query in O(log M)

### Code
#include <bits/stdc++.h>
using namespace std;

const int M = 1e9 + 7;
const int N = 1e6 + 10;

long long fact[N];

// Binary Exponentiation: (a^b) % M
long long binexp(long long a, long long b) {
    long long res = 1;
    while (b > 0) {
        if (b & 1)
            res = (res * a) % M;
        a = (a * a) % M;
        b >>= 1;
    }
    return res;
}

int main() {
    // Precompute factorials
    fact[0] = 1;
    for (int i = 1; i < N; i++) {
        fact[i] = (fact[i - 1] * i) % M;
    }

    int q;
    cin >> q;

    while (q--) {
        int n, k;
        cin >> n >> k;

        if (k < 0 || k > n) {
            cout << 0 << endl;
            continue;
        }

        long long ans = fact[n];
        long long den = (fact[n - k] * 1LL * fact[k]) % M;

        // Fermat's inverse
        ans = (ans * binexp(den, M - 2)) % M;

        cout << ans << endl;
    }

    return 0;
}

