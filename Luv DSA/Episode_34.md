# Comparator Function in depth using C++ Sort

#include <bits/stdc++.h>
using namespace std;

// Comparator function
bool should_i_swap(pair<int,int> a, pair<int,int> b) {
    if (a.first != b.first) {
        return a.first > b.first;   // sort first in ascending order
    } else {
        return a.second < b.second; // if first same, sort second in descending order
    }
}

int main() {
    int n;
    cin >> n;

    vector<pair<int,int>> a(n);

    // Input
    for (int i = 0; i < n; i++) {
        cin >> a[i].first >> a[i].second;
    }

    // Manual sorting (selection/bubble style)
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++) {
            if (should_i_swap(a[i], a[j])) {
                swap(a[i], a[j]);
            }
        }
    }

    // Output
    for (int i = 0; i < n; i++) {
        cout << a[i].first << " " << a[i].second << endl;
    }

    return 0;
}

## Arguments for sort function
sort(a.begin(), a.end(), should_i_swap);

## Comparator Function
If keys equal → decide by second, else by first
bool cmp(pair<int,int> a, pair<int,int> b) {
    if (a.first != b.first) {
        return a.first < b.first;
    }
    return a.second > b.second;
}
sort(v.begin(), v.end(), cmp);

## In-built Comparator Functions
less<T>() → ascending (default)
greater<T>() → descending

less<int>()
greater<int>()

less<string>()
greater<string>()

less<pair<int,int>>() → first ↑ then second ↑
greater<pair<int,int>>() → first ↓ then second ↓

### Usage:
sort(v.begin(), v.end(), greater<int>());
set<int, greater<int>> s;