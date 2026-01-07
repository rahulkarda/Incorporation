# C++ STL Inbuilt Algorithms - Part1

## Algorithms
min_element / max_element → return iterator, use *it to get value
accumulate → sum of elements (#include <numeric>)
count → counts occurrences of a value
find → returns iterator to first occurrence
reverse / sort / next_permutation → operate on ranges
lower_bound / upper_bound → vector sorted, returns iterator

## For Arrays
    int a[5] = {1,2,3,2,5};
    // min_element / max_element
    cout << *min_element(a, a+n) << endl; // 1
    cout << *max_element(a, a+n) << endl; // 5

## For Vectors
#include <bits/stdc++.h>
using namespace std;

int main() {
    vector<int> v = {1,2,3,2,5};

    // min_element / max_element
    cout << *min_element(v.begin(), v.end()) << endl; // 1
    cout << *max_element(v.begin(), v.end()) << endl; // 5

    // accumulate (sum)
    cout << accumulate(v.begin(), v.end(), 0) << endl; // 13

    // count (occurrences of value)
    cout << count(v.begin(), v.end(), 2) << endl; // 2

    // find (returns iterator or v.end() if not found)
    auto it = find(v.begin(), v.end(), 3);
    if(it != v.end()) cout << "Found at index " << it - v.begin() << endl;

    // reverse
    reverse(v.begin(), v.end());
    for(int x : v) cout << x << " "; cout << endl; // 5 2 3 2 1

    // sort
    sort(v.begin(), v.end());  // ascending
    sort(v.rbegin(), v.rend()); // descending

    // next_permutation / prev_permutation
    sort(v.begin(), v.end());
    next_permutation(v.begin(), v.end()); // rearranges to next lexicographic perm
    prev_permutation(v.begin(), v.end()); // rearranges to previous lexicographic perm

    // lower_bound / upper_bound (vector must be sorted)
    auto lb = lower_bound(v.begin(), v.end(), 3); // first >= 3
    auto ub = upper_bound(v.begin(), v.end(), 3); // first > 3
    cout << *lb << " " << *ub << endl;

    // swap
    swap(v[0], v[1]);

    return 0;
}
