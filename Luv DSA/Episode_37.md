# Inbuilt STL Algorithms & Lambda Function - Part 2

## Lambda Functions
Anonymous function you can define inline

### Syntax:
[ captures ] ( parameters ) -> return_type { body }

int main() {
    auto square = [](int x){ return x*x; };  // lambda to square a number
    cout << square(5) << endl;               // Output: 25
}

### Key Points:
Can capture variables from outside scope using [=] (by value) or [&] (by reference).
Often used with STL algorithms (all_of, any_of, count_if, transform, etc.)

### Algorithms
#include <bits/stdc++.h>
using namespace std;

int main() {
    vector<int> v = {2,4,6,8,10};

    // all_of: check if all elements satisfy condition
    bool all_even = all_of(v.begin(), v.end(), [](int x){ return x%2==0; });
    cout << all_even << endl; // 1 (true)

    // any_of: check if any element satisfies condition
    bool any_odd = any_of(v.begin(), v.end(), [](int x){ return x%2!=0; });
    cout << any_odd << endl; // 0 (false)

    // none_of: check if no element satisfies condition
    bool none_gt10 = none_of(v.begin(), v.end(), [](int x){ return x>10; });
    cout << none_gt10 << endl; // 1 (true)

    // count_if: count elements satisfying a condition
    int cnt_even = count_if(v.begin(), v.end(), [](int x){ return x%2==0; });
    cout << cnt_even << endl; // 5

    // find_if / find_if_not
    auto it = find_if(v.begin(), v.end(), [](int x){ return x>5; });
    if(it != v.end()) cout << *it << endl; // 6
    auto it2 = find_if_not(v.begin(), v.end(), [](int x){ return x%2==0; });
    cout << (it2==v.end()) << endl; // 1 (true, all even)

    // transform: apply function to all elements
    vector<int> square(v.size());
    transform(v.begin(), v.end(), square.begin(), [](int x){ return x*x; });
    for(int x : square) cout << x << " "; cout << endl;

    // replace / replace_if
    vector<int> a = {1,2,3,2,4};
    replace(a.begin(), a.end(), 2, 5); // all 2 → 5
    for(int x : a) cout << x << " "; cout << endl;

    return 0;
}

## Queries - Offline and Online

### Online Queries
Answer immediately
Cannot reorder
Updates present
Use: Segment Tree / BIT
Example: update + range sum

### Offline Queries
Read all queries first
Can reorder
No updates
Use: Prefix Sum / Mo’s Algorithm
Example: only range sum queries

### Rule
Updates present → Online
No updates → Offline
