# Binary Search

### Binary Search on Monotonic Functions 
Binary search can be applied not only to sorted arrays, but to any monotonic function.

### Monotonic Functions
A function is monotonic if it changes in only one direction:
Monotonically increasing: once the function becomes true (or increases), it never becomes false again.
Monotonically decreasing: once the function becomes false (or decreases), it never becomes true again.
Predicate function (returns bool) : once true, always true, or once false, always false

In such cases, the search space can be divided into two parts:
one part where the condition is false
one part where the condition is true

Binary search works by repeatedly checking the middle value and discarding the half where the answer cannot lie, reducing the search space by half each step.
This allows us to efficiently find boundary points (like the first true or last false) in O(log N) time instead of linear search.

## Binary Search on Monotonic Functions – Common Examples 

Integer Square Root
Condition: mid*mid ≤ x → T T F F → find largest true

First Bad Version
Condition: isBad(mid) → F F T T → find first true

Lower / Upper Bound
Condition: a[mid] ≥ x or a[mid] > x → F F T T

Koko Eating Bananas
Condition: canEat(mid) → F F T T → find minimum speed

Ship Packages in D Days
Condition: canShip(mid) → F F T T

Allocate Minimum Pages
Condition: canAllocate(mid) → F F T T

Aggressive Cows
Condition: canPlace(mid) → T T F F → find maximum distance

## Search Space 
Search space is the range of all possible answers or all possible states that a problem allows

## Algorithm
int main() {
    int n;
    cin >> n;

    vector<int> v(n);
    for (int i = 0; i < n; ++i) {
        cin >> v[i];
    }

    int to_find;
    cin >> to_find;

    int lo = 0, hi = n - 1;

    while (hi - lo > 1) {
        int mid = (lo + hi) / 2;

        if (v[mid] < to_find) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }

    // final check
    if (v[lo] == to_find) {
        cout << lo << endl;
    } else if (v[hi] == to_find) {
        cout << hi << endl;
    } else {
        cout << -1 << endl;
    }

    return 0;
}

