# What is Bit Masking with example Question

## Intersection of two sorted arrays
Using 2 pointer approach
Time Complexity - O(n)

## Bit Masking
A technique often used to represent a set of items using binary numbers, where each bit in a number corresponds to whether an item is present or not

We have 3 fruits:
Apple (0)
Banana (1)
Orange (2)

We want to use bit masking to represent which fruits a person likes.
Bit Masking Logic:
Apple (0): We’ll assign bit 0 (the least significant bit) to represent Apple
Banana (1): bit 1 will represent Banana
Orange (2): bit 2 will represent Orange

### Intersection and Union using Bit Mask
We perform a & operation to find intersection
We performa a | operation to find union

Person A:   110   (Apple + Banana)
Person B:   011   (Banana + Orange)
----------------
Intersection: 010   (Banana)

### Limit:
unsigned int - 32 items
unsigned long long - 64 items

## Problem 
Consider this problem: There are 𝑁≤5000
workers. Each worker is available during some days of this month (which has 30 days). For each worker, you are given a set of numbers, each from interval [1,30],
representing his/her availability. You need to assign an important project to two workers but they will be able to work on the project only when they are both available. 
Find two workers that are best for the job — maximize the number of days when both these workers are available.

Each person has some working days (1–30)
We store each person's days in a bitmask
Then for every pair:
intersection = mask[i] & mask[j]
common_days = popcount(intersection)

int main() {
    int n;
    cin >> n;

    vector<int> masks(n, 0);

    // Input
    for (int i = 0; i < n; i++) {
        int num_workers;
        cin >> num_workers;

        int mask = 0;
        for (int j = 0; j < num_workers; j++) {
            int day;
            cin >> day;
            mask = mask | (1 << day);
        }
        masks[i] = mask;
    }

    int max_days = 0;
    int person1 = -1, person2 = -1;

    // Compare every pair
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++) {

            int intersection = masks[i] & masks[j];
            int common_days = __builtin_popcount(intersection);

            if (common_days > max_days) {
                max_days = common_days;
                person1 = i;
                person2 = j;
            }
        }
    }

    cout << "Max common days: " << max_days << "\n";
    cout << "Person 1: " << person1 << "\n";
    cout << "Person 2: " << person2 << "\n";

    return 0;
}

### Key Tricks Used
| Trick                   | Purpose                         |
| ----------------------- | ------------------------------- |
| `1 << day`              | Set bit for that day            |
| `mask1 & mask2`         | Get common days                 |
| `__builtin_popcount(x)` | Count set bits fast             |
| Bitmask                 | Compress 30 days into 1 integer |

### Complexity 
| Part            | Time        |
| --------------- | ----------- |
| Input           | O(N * days) |
| Pair comparison | O(N²)       |
| Bit ops         | O(1)        |




