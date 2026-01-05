# Codechef GCDQ: Easy Medium Question on Prefix Computation

int main() {
        int t;
        cin>>t;
        while(t--){
        int n, q;
        cin >> n >> q;

        // 1-based array
        int a[n + 10];
        for (int i = 1; i <= n; i++) {
            cin >> a[i];
        }

        while (q--) {
            int l, r;
            cin >> l >> r;

            int gc = 0;  // gcd identity

            // GCD of elements before l
            for (int i = 1; i <= l - 1; i++) {
                gc = __gcd(gc, a[i]);
            }

            // GCD of elements after r
            for (int i = r + 1; i <= n; i++) {
                gc = __gcd(gc, a[i]);
            }

            cout << gc << endl;
        }
    }
    return 0;
}

## Prefix–Suffix GCD Solution (Optimized)

int main() {
   
    int t;
    cin >> t;
    while (t--) {
        int n, q;
        cin >> n >> q;

        // 1-based arrays
        int a[n + 10];
        int prefix[n + 10];
        int suffix[n + 10];

        // Read array
        for (int i = 1; i <= n; i++) {
            cin >> a[i];
        }

        // Base cases
        prefix[0] = 0;
        suffix[n + 1] = 0;

        // Build prefix GCD
        // prefix[i] = gcd(a[1] ... a[i])
        for (int i = 1; i <= n; i++) {
            prefix[i] = __gcd(prefix[i - 1], a[i]);
        }

        // Build suffix GCD
        // suffix[i] = gcd(a[i] ... a[n])
        for (int i = n; i >= 1; i--) {
            suffix[i] = __gcd(suffix[i + 1], a[i]);
        }

        // Answer queries
        while (q--) {
            int l, r;
            cin >> l >> r;

            // GCD of elements excluding [l, r]
            int ans = __gcd(prefix[l - 1], suffix[r + 1]);
            cout << ans << "\n";
        }
    }

    return 0;
}

### Key Formula (IMPORTANT)
For each query [l, r]:
GCD excluding [l, r]
= gcd( prefix[l-1], suffix[r+1] )

### Complexity
Preprocessing: O(n)
Each query: O(1)
Total: O(n + q) per test case ✅

### Why this works
Prefix stores GCD from the left
Suffix stores GCD from the right
GCD is associative → safe to combine