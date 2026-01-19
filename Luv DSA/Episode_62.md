# Number Theory Practice Question for Modular Multiplicative Inverse

## Problem
Problem
Our Friend Monk has finally found the Temple of Programming secrets. However, the door of the temple is firmly locked. Now, as per the rules of the temple, Monk needs to enter a Secret Password in a special language to unlock the door. This language, unlike English consists of K alphabets. The properties of this secret password are:
It has a length of N characters
It is composed only of the K characters belonging to the Special language
Each character belonging to the special language has been used at max once in the secret code
Now, Monk has no idea about what the ideal password may be and needs you help. You need to help Monk find the total number of distinct candidate Strings for it Modulo 1e9+7

Input Format:
The first line contains a single integer T denoting the number of test cases. Each of the next T lines contain two integers N and K denoting the length of the Secret Password and the number of characters of the Special language to be used respectively.

Output Format:
For each test case, output the number of possible distinct secret passwords Modulo 1e9+7

Constraints:
1<=T<=10
1<=N<=K<=10^5

### Approach
Number of passwords = P(K, N) = K! / (K - N)!

### Final Formula (Modulo)
Answer = fact[K] * inverse(fact[K - N]) % M

Using Fermat’s Little Theorem:
inverse(x) = x^(M-2) % M

## Code
#include <bits/stdc++.h>
using namespace std;

const int M = 1e9 + 7;
const int MAXN = 1e6 + 10;

long long fact[MAXN];

// Binary exponentiation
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
    for (int i = 1; i < MAXN; i++) {
        fact[i] = (fact[i - 1] * i) % M;
    }

    int T;
    cin >> T;

    while (T--) {
        int N, K;
        cin >> N >> K;

        // If N > K, impossible
        if (N > K) {
            cout << 0 << "\n";
            continue;
        }

        long long ans = fact[K];
        long long denom = fact[K - N];

        // Multiply by modular inverse
        ans = (ans * binexp(denom, M - 2)) % M;

        cout << ans << "\n";
    }

    return 0;
}

## Complexity
Time Complexity: O(N + t·log M)
Space Complexity: O(N)



