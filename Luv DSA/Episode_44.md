# Advanced Binary Search with Predicate Function | SPOJ AGGRCOW

## Aggressive Cows – Problem Statement
You are given N stalls located at different positions along a line and C cows.
Each stall can hold at most one cow.

Your task is to place all C cows in the stalls such that the minimum distance between any two cows is as large as possible.

Input
An integer N (number of stalls) and C (number of cows)
An array of N integers, where each integer represents the position of a stall

Output
Print the maximum possible minimum distance between any two cow

### Code
#include <bits/stdc++.h>
using namespace std;

const int N = 1e5 + 10;
int n, cows;
int positions[N];

bool canPlaceCows(int minDist) {
    int lastPos = -1;
    int cows_ct = cows;

    for (int i = 0; i < n; ++i) {
        if (lastPos == -1 || positions[i] - lastPos >= minDist) {
            cows_ct--;
            lastPos = positions[i];
            if (cows_ct == 0) return true;
        }
    }
    return false;
}

int main() {
    int t;
    cin >> t;

    while (t--) {
        cin >> n >> cows;
        for (int i = 0; i < n; ++i) {
            cin >> positions[i];
        }

        sort(positions, positions + n);

        int lo = 0, hi = 1e9;
        while (hi - lo > 1) {
            int mid = (lo + hi) / 2;
            if (canPlaceCows(mid)) {
                lo = mid;
            } else {
                hi = mid - 1;
            }
        }

        if (canPlaceCows(hi)) cout << hi << endl;
        else cout << lo << endl;
    }
    return 0;
}

## Time Complexity
O(N log N + N log(maxDistance))
Usually written as:
O(N log N)
since log(maxDistance) is small compared to N.