# Large Exponentiation with ETF & Euler's Theorem

## For calculating : a^b^c (If b <= 10^18)

const int M = 1e9+7;

int binExp(int a, long long b) {
    a %= M;
    int ans = 1;

    while (b > 0) {
        if (b & 1) {
            ans = (ans * 1LL * a) % M;
        }
        a = (a * 1LL * a) % M;
        b >>= 1;
    }

    return ans;
}

## Co-prime
Two numbers are coprime if their GCD = 1, meaning they share no common factor except 1
gcd(a,b) = 1

## Euler Totient Function (ETF / φ(n))
φ(n) = number of integers ≤ n that are coprime with n
ϕ(n) = | { k | 1 ≤ k ≤ n, gcd(k, n) = 1 } |

### Formula: 
ϕ(n)=n×∏(1−1/pi)

ϕ(5) = 5 × (1−1/5) = 4
ϕ(6) = 5 × (1−1/2) × (1-1/3)  = 2

Examples
φ(1) = 1
φ(5) = 4 → {1,2,3,4}
φ(8) = 4 → {1,3,5,7}
φ(10) = 4 → {1,3,7,9}

## ## Euler Power Reduction
If gcd(a, m) = 1, then:

a^b mod m = a^(b mod ϕ(m)) mod m

This follows from Euler’s theorem:

a^ϕ(m) ≡ 1 (mod m)

If n is prime: 
ϕ(n) = n(1-1/n) = n-1

### Final Formula:
If M is any number:
a^b mod M = (a^(b mod ϕ(M))) mod M

If M is prime:
a^b mod M = (a^(b mod (M-1))) mod M
