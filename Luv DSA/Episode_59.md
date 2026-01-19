# Sieve Algorithm: How to find Prime Numbers Optimally

## Sieve of Eratosthenes — Prime Number Algorithm
Efficiently find all prime numbers up to N

### Idea (How it works)
Assume all numbers are prime
Start from 2 (first prime)
Mark all multiples of a prime as non-prime
Move to the next unmarked number
Repeat

### Time & Space Complexity
Time: O(N log log N)
Space: O(N)

### Optimized Sieve Code 
#include <bits/stdc++.h>
using namespace std;

const int N = 1e7 + 10;
vector<bool> isPrime(N, true);

int main() {
    isPrime[0] = isPrime[1] = false;

    for (int i = 2; i * i < N; i++) {
        if (isPrime[i]) {
            for (int j = i * i; j < N; j += i) {
                isPrime[j] = false;
            }
        }
    }

    // Print primes up to 100
    for (int i = 2; i <= 100; i++) {
        if (isPrime[i]) cout << i << " ";
    }
}