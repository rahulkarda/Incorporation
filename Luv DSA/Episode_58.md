# Prime Check & Prime Factorisation

## Prime Number
A prime number is a number greater than 1 that has only two divisors: 1 and itself

## Finding Primes

### Brute force 

int main() {
    int n;
    cin >> n;

    bool isPrime = true;

    if (n <= 1) {
        isPrime = false;
    } else {
        for (int i = 2; i < n; i++) {
            if (n % i == 0) {
                isPrime = false;
                break;
            }
        }
    }
    cout<<isPrime;
    return 0;
}

Time Complexity : O(N)

### Sqrt(N) Approach
To check if a number is prime, test divisibility only up to √N  
If any number divides N in this range, N is not prime  
This reduces time complexity from O(N) to O(√N)

int main() {
    int n;
    cin >> n;

    bool isPrime = true;

    if (n <= 1) {
        isPrime = false;
    } else {
        for (int i = 2; i * i <= n; i++) {
            if (n % i == 0) {
                isPrime = false;
                break;
            }
        }
    }
    cout<<isPrime;
    return 0;
}

### Prime Factorization
Prime factorization expresses a number as a product of prime numbers

Example  
36 = 2 × 2 × 3 × 3  
36 = 2² × 3²

## Smallest Divisor of a Number is Always Prime
The smallest divisor of a number n (other than 1) is always prime
Why
If the smallest divisor d were not prime, then it could be written as
d = a × b
where both a and b are smaller than d
That means a would also divide n, which contradicts the fact that d is the smallest divisor
So the smallest divisor must be prime

## Brute force Prime Factorization
int main() {
    int n;
    cin >> n;

    vector<int> prime_factors;

    for(int i = 2; i <= n; ++i) {
        while(n % i == 0) {
            prime_factors.push_back(i);
            n /= i;
        }
    }

    for(int prime : prime_factors) {
        cout << prime << " ";
    }

    return 0;
}

Time Complexity → O(N)

## Sqrt optimized prime factorization

int main() {
    int n;
    cin >> n;

    vector<int> prime_factors;

    for(int i = 2; i * i <= n; ++i) {
        while(n % i == 0) {
            prime_factors.push_back(i);
            n /= i;
        }
    }

    if(n > 1)
        prime_factors.push_back(n);

    for(int prime : prime_factors) {
        cout << prime << " ";
    }

    return 0;
}

Time Complexity → O(√N)
Works because smallest divisor is always prime