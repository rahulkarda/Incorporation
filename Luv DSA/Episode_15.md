# Must Know Concept in Pre-Computation for every Competitive Programmer

int main() {
    int n, m;
    cin >> n >> m;

    vector<long long> ar(n + 2, 0); // difference array

    while (m--) {
        int a, b, d;
        cin >> a >> b >> d;

        ar[a] += d;        // start range
        ar[b + 1] -= d;    // end range
    }

    // Build prefix sum
    for (int i = 1; i <= n; i++) {
        ar[i] += ar[i - 1];
    }

    long long mx = 0;
    for (int i = 1; i <= n; i++) {
        mx = max(mx, ar[i]);
    }

    cout << mx << endl;
}

## Trick Summary (MEMORIZE THIS)
Difference Array Update
diff
+ at l
- at r+1

Prefix Build
ar[i] = ar[i] + ar[i-1]