# Upper Bound and Lower Bound in C++ STL

## Works correctly on sorted containers

| Function      | Meaning             | Think of it as… |
| ------------- | ------------------- | --------------- |
| `lower_bound` | First element ≥ val | “At least”      |
| `upper_bound` | First element > val | “Strictly more” |

## Time Complexity
lower_bound & upper_bound → binary search → O(log N)

## Syntax
lower_bound(start, end, val) 
upper_bound(start, end, val)

lower_bound and upper_bound in C++ STL internally use binary search when applied to sorted arrays, vectors, or random-access iterators
For set, map, and other ordered containers, they use the container’s internal BST structure to achieve O(log N) search.
lower_bound and upper_bound return an iterator, not the value itself

## Lower bound and Upper Bound with Arrays

int arr[] = {1, 3, 3, 5, 7};
    int n = sizeof(arr)/sizeof(arr[0]);
    int val = 3;

    // Important: array must be sorted
    sort(arr, arr+n);

    // lower_bound → first element >= val
    int* lb = lower_bound(arr, arr+n, val);
    cout << "Lower bound of " << val << " is at index " << lb - arr << endl;

    // upper_bound → first element > val
    int* ub = upper_bound(arr, arr+n, val);
    cout << "Upper bound of " << val << " is at index " << ub - arr << endl;

    // Count occurrences of val
    int count = ub - lb;
    cout << val << " occurs " << count << " times" << endl;

## Lower bound and Upper Bound with Vectors
vector<int> v = {1, 3, 3, 5, 7};
sort(v.begin(), v.end());   // must sort first

auto lb = lower_bound(v.begin(), v.end(), 3); // points to first 3
auto ub = upper_bound(v.begin(), v.end(), 3); // points to 5

cout << "Lower bound index: " << lb - v.begin() << endl; // 4
cout << "Upper bound index: " << ub - v.begin() << endl; // 7

if(ub == v.end()){
    cout<<"Not Found";
    return 0;
}

## Lower bound and Upper bound with Sets and Maps
Syntax differs because vectors need iterators for binary search, while sets/maps have built-in sorted structure with member functions for O(log N) search

### Set
set<int> s = {1,2,3,5,7};
auto lb = s.lower_bound(5);  // iterator
auto ub = s.upper_bound(5);  // iterator

### Map (works on keys)
map<int,string> m = {{1,"a"},{3,"b"},{5,"c"}};
auto lb = m.lower_bound(3);  // iterator to first key >= 3
auto ub = m.upper_bound(3);  // iterator to first key > 3

