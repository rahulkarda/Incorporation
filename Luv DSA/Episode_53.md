# GCD and LCM using Euclid's Algorithm With Applications

## LCM & GCD – Prime Factor Power Trick
Step 1: Prime factorize each number
4  = 2²
12 = 2² × 3¹
18 = 2¹ × 3²

### GCD (HCF) Trick
Take the LOWEST power of each common prime
2 → min(2, 2, 1) = 1
3 → min(0, 1, 2) = 0
GCD = 2¹ × 3⁰ = 2

### LCM Trick
Take the HIGHEST power of each prime
2 → max(2, 2, 1) = 2
3 → max(0, 1, 2) = 2
LCM = 2² × 3² = 36

#### Memory Rule 
GCD  → lowest powers
LCM  → highest powers

## Fast Shortcut (No full factorization)
For two numbers:
LCM × GCD = Product of numbers

Example:
12 × 18 = 216
GCD = 6
LCM = 216 / 6 = 36

## Euclid’s Method (Long Division) for GCD / HCF
Rule:
GCD(a, b) = GCD(b, a % b)
Repeat until remainder = 0

Example 1: GCD(12, 18)
18 = 12 × 1 + 6
12 = 6  × 2 + 0
GCD = 6

## Time complexity: 
O(log min(a, b))
Works for very large numbers
Preferred over prime factorization

## Iterative Euclid Algorithm
int gcd(int a, int b) {
    while (b != 0) {
        int rem = a % b;
        a = b;
        b = rem;
    }
    return a;
}

## Recursive Version
int gcd(int a, int b) {
    if (b == 0)
        return a;
    return gcd(b, a % b);
}

## LCM Using Euclid
int gcd(int a, int b) {
    return (b == 0) ? a : gcd(b, a % b);
}

long long lcm(int a, int b) {
    return (1LL * a * b) / gcd(a, b);
}

## Edge Case Tip
gcd(0, x) = x
gcd(x, 0) = x

## Complexity
| Version   | Time Complexity | Space                        |
| --------- | --------------- | ---------------------------- |
| Iterative | O(log min(a,b)) | O(1)                         |
| Recursive | O(log min(a,b)) | O(log min(a,b)) (call stack) |

## C++ Inbuilt GCD & LCM 
#include <numeric>
int g = std::gcd(a, b);
int l = std::lcm(a, b);

Available from C++17
Time Complexity: O(log min(a, b))
Uses Euclid’s algorithm
Handles negatives and zero safely

## GCD of three numbers
gcd(a, b, c) = gcd(gcd(a, b), c)

#### Why it works
GCD is associative
Common divisor of a and b, then with c

## Minimum (Reduced) Fraction of a / b
= (a / gcd(a, b)) / (b / gcd(a, b))

int a = 12, b = 18;
int g = gcd(a, b);
cout << (a / g) << "/" << (b / g) << endl;

#### Why
GCD is the largest common factor
Dividing numerator and denominator by it gives the lowest terms

## Euclid’s Identity
gcd(a, b) = gcd(b, a % b)
(valid for b ≠ 0)