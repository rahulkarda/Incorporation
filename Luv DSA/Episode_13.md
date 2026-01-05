# Pre-Computation using Prefix Sum in 1D/2D Arrays

## Calculating sum from L to R index in Array
// arr is 1-based: arr[N]
int prefix[N];
prefix[0] = 0;

// Build prefix sum
for(int i = 1; i <= n; i++)
    prefix[i] = prefix[i-1] + arr[i];

// Sum from L to R (1-based)
int sum = prefix[R] - prefix[L-1];


Explanation (short):
prefix[i] = sum of first i elements (arr[0] + arr[1] + ... + arr[i-1]).
Sum of arr[L..R] = prefix[R+1] - prefix[L]

### Time Complexity
Preprocessing: O(n)
Query: O(1)

### Code 
// Max size (1e5) + buffer
const int N = 1e5 + 5;

// a[]  -> original array (1-based)
// pf[] -> prefix sum array
long long a[N], pf[N];

int main() {
    int n;
    cin >> n;

    // Prefix sum base case
    pf[0] = 0;

    // Read array and build prefix sum
    // pf[i] = a[1] + a[2] + ... + a[i]
    for (int i = 1; i <= n; i++) {
        cin >> a[i];
        pf[i] = pf[i - 1] + a[i];
    }

    int q;
    cin >> q;

    // Process each query
    while (q--) {
        int l, r;
        cin >> l >> r;

        // Sum of subarray [l, r]
        // = pf[r] - pf[l - 1]
        long long sum = pf[r] - pf[l - 1];

        cout << sum << "\n";
    }
    return 0;
}

## Prefix sum in 2D array (1-based matrix)
prefix[i][j] = sum of all elements in rectangle (1,1) to (i,j)

Formula:
prefix[i][j] = a[i][j] + prefix[i-1][j] + prefix[i][j-1] - prefix[i-1][j-1]
  
