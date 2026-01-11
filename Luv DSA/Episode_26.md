# C++ STL MAPS - Part 2: Unordered Maps & Multimaps
Difference between maps and unordered maps is in :
1. Inbuilt implementation - Uses hash table
2. Time Complexity - O(1) average, O(n) worst-case
3. Valid keys data type - int, long long, string (pair needs custom hash)

## Unordered maps
unordered_map<int, string> m;
    m[1] = "abc";   // O(1)
    m[5] = "cdc";
    m[3] = "acd";
    m[6] = "a";

## Problem - 
Given N strings
Given Q queries
For each query, you are given a string
Print the frequency of that string
Constraints
N ≤ 10^6
Q ≤ 10^6
|S| ≤ 100

int main() {
    int n;
    cin >> n;
    unordered_map<string, int> m;
    string s;
    // Read N strings
    for (int i = 0; i < n; i++) {
        cin >> s;
        m[s]++;
    }
    int q;
    cin >> q;
    // Process Q queries
    while (q--) {
        cin >> s;
        cout << m[s] << "\n";
    }

    return 0;
}

## Multimaps (Basic)
A multimap is like a map, but it allows multiple elements with the same key
Keys are still sorted in ascending order by default
Useful when you need one key to map to multiple values

multimap<int, string> mm;   // multimap with int key and string value
mm.insert({1, "apple"});
mm.insert({1, "apricot"});  // same key allowed
mm.insert({2, "banana"});

## You cannot use operator[] like map (because keys can be duplicate).
Use iterators or range functions.

for (auto it = mm.begin(); it != mm.end(); ++it) {
    cout << it->first << " " << it->second << endl;
}

### Time Complexity
Map / Multimap → log n always (avg & worst)
Unordered Map → O(1) avg, O(n) worst

