# Must Do Sieve Questions 

## Problem
Here is another task for you, prepared by Monk himself. So, this is how it goes :
Given an integer array A of size N, Monk needs you to answer T queries for him. In each query, he gives you 2 integers P and Q. In response to each of these queries, you need to tell Monk the count of numbers in array A. that are either divisible by P, Q, or both.
Can you cope with this ?

Input Format :
The first line contains a single integer N denoting the size of array A. The next line contains N space separated integers, where the ith
integer denotes A[i]
The next line contains a single integer T denoting the number of queries Monk poses to you. Each of the next T lines contains 2 space separated integers P and Q

Output Format :
For each query, print the answer on a new line

## Approach
For each query (P, Q):
Count numbers in array A that are
divisible by P
or divisible by Q
or divisible by both

Key mathematical idea:
Let
ct[x] = count of numbers in A divisible by x

Then using inclusion–exclusion:
Answer = ct[P] + ct[Q] − ct[lcm(P, Q)]

### Why subtract lcm
Numbers divisible by both P and Q are counted twice
They are exactly the numbers divisible by lcm(P, Q)

### Precomputation idea (core optimization)
Instead of checking the array for every query (too slow), we precompute:
hsh[x] → frequency of number x in array
multiples_ct[i] → count of array elements divisible by i

How multiples_ct is built
for (int i = 1; i < N; i++) {
    for (int j = i; j < N; j += i) {
        multiples_ct[i] += hsh[j];
    }
}
This is like a sieve
For each i, we sum frequencies of all its multiples

## Code
#include <bits/stdc++.h>
using namespace std;

const int N = 2e5 + 10;

int hsh[N];
int multiples_ct[N];

int main() {
    int n;
    cin >> n;

    for (int i = 0; i < n; i++) {
        int x;
        cin >> x;
        hsh[x]++;
    }

    for (int i = 1; i < N; i++) {
        for (int j = i; j < N; j += i) {
            multiples_ct[i] += hsh[j];
        }
    }

    int t;
    cin >> t;

    while (t--) {
        int p, q;
        cin >> p >> q;

        long long lcm = p * 1LL * q / __gcd(p, q);

        long long ans = multiples_ct[p] + multiples_ct[q];
        if (lcm < N) ans -= multiples_ct[lcm];

        cout << ans << "\n";
    }

    return 0;
}

## Time complexity
Precomputation
O(N log N)

Each query
O(1)

Total
O(N log N + T)

Efficient even for large inputs