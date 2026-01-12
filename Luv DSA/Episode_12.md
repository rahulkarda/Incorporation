# Pre-Computation Techniques Basics & Hashing

## Factorial calculation using Precomputation Technique
const int M = 1e9 + 7;
const int N = 1e5 + 10;

long long fact[N];

int main() {
    // Precomputation
    fact[0] = fact[1] = 1;                // base cases
    for(int i = 2; i < N; i++) {
        fact[i] = (fact[i-1] * i) % M;    // factorial recurrence
    }
    int t;
    cin >> t;
    while(t--) {
        int n;
        cin >> n;
        cout << fact[n] << '\n';          // O(1) query
    }
}
### Time Complexity
Precomputation: O(N)
Queries/Test cases: O(T) 
Total: O(N + T)

### Space Complexity
O(N) (for factorial array)

### When to Apply This Technique
Multiple test cases
Repeated calculations
Constraints up to 1e5 – 1e6

### Famous Problems Using Precomputation
Factorials & nCr
Prefix sum / suffix sum
Prime sieve
DP lookup tables

## Frequency Array / Counting Occurrences
const int N = 1e7 + 10;
int hsh[N];   // frequency array

int main() {
    int n;
    cin >> n;
    for(int i = 0; i < n; i++) {
        int x;
        cin >> x;
        hsh[x]++;           // count frequency
    }
    int q;
    cin >> q;
    while(q--) {
        int x;
        cin >> x;
        cout << hsh[x] << '\n';   // O(1) query
    }
}

## Trick to remember frequent array
nums[i] = the value inside array
hash[value] = frequency of that value

### Time Complexity:
Reading input -	O(N)
Precomputation - O(N)
Each query - O(1)
Total - O(N + Q) 

### Space Complexity:
O(maxValue) (Here 1e7)

### When to Use Frequency Array
Values are integers
Range is small / bounded
Need fast lookup

## How to Hash Negative Numbers in Competitive Programming
2 ways -
1. STL - map, unordered map
2. Offset Technique - Shift all values by a fixed OFFSET so indices become non-negative.

### Formula:
index = value + OFFSET
### Choose OFFSET:
OFFSET ≥ |minimum possible value|

Example
Range: [-100000, 100000]
OFFSET = 100000

### Short Code
const int OFFSET = 100000;
int hsh[200005];

hsh[x + OFFSET]++;        // store
cout << hsh[x + OFFSET]; // query

### Complexity:
Time: O(1)
Space: O(range)