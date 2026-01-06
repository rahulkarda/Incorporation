# Inbuilt Sort in C++ STL

int main() {
    int n;
    cin >> n;

    int a[n];
    for (int i = 0; i < n; i++) {
        cin >> a[i];
    }

    sort(a, a + n);

    for (int i = 0; i < n; i++) {
        cout << a[i] << " ";
    }

    cout << endl;
    return 0;
}

## Introsort
C++ std::sort uses Introsort.
Introsort = Hybrid algorithm
Quicksort → fast on average
Heapsort → guarantees O(n log n) worst-case
Insertion sort → for very small subarrays

### Why Introsort?
Quicksort alone can degrade to O(n²)
Introsort starts with Quicksort
If recursion depth gets too large → switches to Heapsort
This ensures worst-case O(n log n)

### In C++ STL:
std::sort() → Introsort
std::stable_sort() → Merge Sort
std::partial_sort() → Heap-based

### Complexity:
Case	Time
Best	O(n log n)
Average	O(n log n)
Worst	O(n log n)

## Sorting ways
1. Array - sort(a, a+n);
2. Vector - sort(v.begin(), v.end());
3. String - sort(s.begin(), s.end());
4. Deque - sort(d.begin(), d.end());
5. Descending Order - sort(v.begin(), v.end(), greater<int>());
6. Set (auto-sorted)
set<int> s;                 // ascending
set<int, greater<int>> s;   // descending
7. Map (by key)
map<int,int> m;                   // ascending
map<int,int,greater<int>> m;      // descending