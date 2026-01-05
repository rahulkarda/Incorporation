# ITERATORS: Pointer like structure in C++ STL
An iterator in C++ is an object that allows you to traverse through the elements of a container (like arrays, vectors, or lists) in a controlled manner. It acts like a pointer and provides an easy way to access elements in a container without directly using indices.

int main() {
    vector<int> v = {2, 3, 5, 6, 7};

    // Print vector using index
    for (int i = 0; i < v.size(); i++) {
        cout << v[i] << " ";
    }
    cout << endl;

    // Iterator usage
    vector<int>::iterator it = v.begin();

    // Access next element using iterator arithmetic
    cout<< *it << endl; 
    cout << *(it + 1) << endl;

    while(it!=v.end()){
        cout<< *it << endl;
        it++;
    }

    for(it = v.begin(); it != v.end(); it++){
        cout << *it << endl;
    }

    return 0;
}

## Continous nature of Iterators
Continous for vectors but not for maps and sets
it++ -> moves to next iterator
it + 1 -> moves to next location

## Iterator in vector of pair
vector < pair < int, int>> v_p = {{1,2}, {2,3}, {3,4}};

    // Iterator for vector of pairs
    vector<pair<int, int>>::iterator it;
    for (it = v_p.begin(); it != v_p.end(); ++it) {
        cout << (*it).first << " " << (*it).second << endl;
    }
    for (it = v_p.begin(); it != v_p.end(); ++it) {
        cout << it->first << " " << it->second << endl;
    }

### (*it).first == it->first

### Iterator functions common for all standard containers in C++, including:
[set / multiset / unordered_set / unordered_multiset
map / multimap / unordered_map / unordered_multimap
vector, deque, list, array, etc]

.begin() -> Returns an iterator pointing to the first element of the set
.end()  -> Returns an iterator pointing next to the last element of the set
.rbegin() -> Returns a reverse iterator pointing to the last element of the set
.rend() -> Returns a reverse iterator pointing before the first element of the set