# Nth Root of a Number using Binary Search

## Algorithm for Square Root
double eps = 1e-6; //precision control 

int main() {
    double x;
    cin >> x;

    double lo = 1, hi = x, mid;

    while (hi - lo > eps) { //Loop continues until the answer is accurate up to 6 decimal places
        mid = (hi + lo) / 2;

        if (mid * mid < x) {
            lo = mid;
        } else {
            hi = mid;
        }
    }

    cout << lo << endl;
    return 0;
}

## Complexity for square root with decimal d accuracy
Time Complexity = O(log 10^d) - for d decimal places
Space Complexity = O(1) 

## Algorithm for Square Root

double eps = 1e-7;

// computes mid^n
double multiply(double mid, int n) {
    double ans = 1.0;
    for (int i = 0; i < n; i++) {
        ans *= mid;
    }
    return ans;
}

int main() {
    double x;
    int n;
    cin >> x >> n;   // x = number, n = root

    double lo = 1.0, hi = x, mid;

    while (hi - lo > eps) {
        mid = (lo + hi) / 2.0;

        if (multiply(mid, n) < x) {
            lo = mid;
        } else {
            hi = mid;
        }
    }

    cout << fixed << setprecision(6) << lo << endl;
    return 0;
}

### Complexity for Pth Root of number N with decimal d accuracy
Time Complexity - O(P*log(N*10^d))


