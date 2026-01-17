# Basics of Factors and Divisors related problems

## Divisors in Programming Methods
Finding Divisors using Brute Force  
Sqrt(N) approach  
Count and Sum of divisors  
Optimised formulae for Count and Sum  

## Brute Force
int main() {
    int n;
    cin >> n;

    int count = 0, sum = 0;

    for(int i = 1; i <= n; i++) {
        if(n % i == 0) {
            count++;
            sum += i;
        }
    }

    cout << "Count = " << count << endl;
    cout << "Sum = " << sum << endl;
}

Time Complexity: O(N)

## Square Root Optimized Method
int main() {
    int n;
    cin >> n;

    int count = 0, sum = 0;

    for(int i = 1; i * i <= n; i++) {
        if(n % i == 0) {
            count++;
            sum += i;

            if(i != n / i) {
                count++;
                sum += n / i;
            }
        }
    }

    cout << "Count = " << count << endl;
    cout << "Sum = " << sum << endl;
}

Time Complexity: O(√N)

## Divisors Using Prime Factorization
If x = p1^m1 × p2^m2 × p3^m3
Then
Number of divisors = (m1 + 1)(m2 + 1)(m3 + 1)

Example 
36 = 2^2 × 3^2
So
Number of divisors = (2 + 1)(2 + 1)
                   = 3 × 3
                   = 9

Meaning
Each exponent contributes choices from 0 to m
So count = product of (exponent + 1)

Divisors of 36
1, 2, 3, 4, 6, 9, 12, 18, 36
Total = 9 divisors

## Formula 
If a number is written in prime factorized form:
n = p1^m1 × p2^m2 × p3^m3 × ...
where  
pi are prime factors  
mi are their powers  

## Count of Divisors
(m1 + 1)(m2 + 1)(m3 + 1)...

## Sum of Divisors
(p1^(m1+1) - 1) / (p1 - 1)  
× (p2^(m2+1) - 1) / (p2 - 1)  
× (p3^(m3+1) - 1) / (p3 - 1)  
× ...

## Example
36 = 2^2 × 3^2

### Count of divisors
(2 + 1)(2 + 1) = 9

### Sum of divisors
(2^3 - 1) / (2 - 1) × (3^3 - 1) / (3 - 1)  
= 7 × 13  
= 91

## Note
These formulas are derived from Geometric Progression (GP)
