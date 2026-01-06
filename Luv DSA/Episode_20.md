# C++ STL

## Container, Iterators, Algorithms, Functions

### Containers
1. Sequential - Vectors, Stack, Queue, Pair (not a container)
2. Ordered - Maps, Multimap, Set, Multiset
3. Unordered - Unordered map, Unordered set

### Nested Containers
vector < vector < int> >
map < int, vector < int> >
set(pair < int, string>)
vector < map < int, set int >>

### Iterators
- Point to memory address of containers
- begin(), end()
- vector<int> :: iterator it;
- How to write in short?
- Continuity for containers

### Algorithms
- Upper bound
- Lower bound
- Sort (Comparator)
- max_element
- min_element
- accumulate
- reverse
- count
- find
- next_permutations
- prev_permutations

### Functors
Classes which can act as functions

## Default Sorting in C++ STL Containers
map — sorts keys in ascending order by default.
set — sorts elements in ascending order by default.
multiset — also sorts in ascending order by default.

### How to change sorting order?
Use custom comparators like greater<T> for descending order.

### Example:
map < int, string, greater < int >> descendingMap;  // keys sorted descending
set < int, greater < int >> descendingSet;          // elements sorted descending