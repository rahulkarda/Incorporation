# C++ STL MAPS - Part 1

### In C++ STL, the ordered tree-based containers are implemented using Red-Black Trees
map < int ,string > m;
m[0] = "abc";
m[5] = "cde";
m.insert({4,"afg"});
m[6]; //O(log n) [Empty string is inserted]
map < int, string > ::iterator it;
for(it = m.begin(); it != m.end(); it++){
    cout<< it->first << " " << it->second;
    cout << endl;
}
for(auto &pr : m){
    cout << pr.first << " " << pr.second << endl;
}
cout << m.size();

### Map stores elements sorted by key 
### Map does NOT allow duplicate keys

## Time Complexity
| Operation       | Complexity | Notes                                  |
| --------------- | ---------- | -------------------------------------- |
| Insertion       | O(log n)   | Tree is rebalanced after insertion     |
| Access / Search | O(log n)   | Using `m[key]` or `find(key)`          |
| Deletion        | O(log n)   | Element is removed and tree rebalanced |

### Time Complexity of Insertion in map depends on the key
map<int, int> → insertion: O(log n)
map<string, string> → insertion: O(len(string) × log n)


## Map operations
map.find() - Iterator to key if exists
map.erase() - Delete 
m.clear() - removes all elements from the map

map<int, string> m;
    m[1] = "abc";   // O(log n)
    m[5] = "cdc";
    m[3] = "acd";
    m[6] = "a";
    m[5] = "cde";   // overwrite value of key 5
    map.erase(3); // O(log n)
    auto it = m.find(5);   // O(log n)
    map.erase(it); //can also give iterator to that key
    m.clear(); //removes all elements from the map
    if (it == m.end()) {
        cout << "NO value";
    } else {
        cout << (*it).first << " " << (*it).second;
    }

## Problem - 
Given N strings, print unique strings in lexicographical order along with their frequency
Constraints:
N ≤ 10^5
|S| ≤ 100 (length of each string)

int main() {
    int n;
    cin >> n;
    map<string, int> m;
    string s;
    for (int i = 0; i < n; i++) {
        cin >> s;
        m[s]++;   // count frequency
    }
    for (auto &it : m) {
        cout << it.first << " " << it.second << endl;
    }
}

