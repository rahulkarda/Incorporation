# Sieve Variations

## Highest Prime and Lowest Prime

const int N = 1e7 + 10;               // Upper limit
vector<bool> isPrime(N, true);        // isPrime[i] = true if i is prime
vector<int> lp(N, 0), hp(N, 0); 

int main() {
    // lp[i] = lowest prime factor, hp[i] = highest prime factor

    // 0 and 1 are not prime
    isPrime[0] = isPrime[1] = false;

    // Sieve of Eratosthenes with lp and hp tracking
    for(int i = 2; i < N; ++i) {
        if(isPrime[i]) { // If i is prime
            lp[i] = hp[i] = i;
            for(int j = 2 * i; j < N; j += i) {
                isPrime[j] = false;       // Mark multiple as non-prime
                hp[j] = i;                // Current prime i is highest prime factor of j
                if(lp[j] == 0) lp[j] = i; // First prime dividing j is its lowest prime factor
            }
        }
    }
    for(int i = 1; i < 100; i++){
        cout<<lp[i]<<" "<<hp[i]<<endl;
    }
    return 0;
}

## Prime factorization using hp[]
    int main(){
    int num;
    cin >> num;                        // Number to factorize
    vector<int> prime_factors;

    while(num > 1) {
        int prime_factor = hp[num];    // Get highest prime factor
        while(num % prime_factor == 0){ // Divide out all occurrences
            num /= prime_factor;
            prime_factors.push_back(prime_factor);
        }
    }

    // Print result
    cout << "Prime factors (with repetition) of the number: ";
    for(int pf : prime_factors) cout << pf << " ";
    cout << "\n";

    return 0;
}

## Divisors
const int N = 1e5 + 10;

// divisors[x] will store ALL divisors of x
vector<int> divisors[N];

int main() {

    // Build divisors for every number from 1 to N
    // Idea:
    // If i divides j, then i is a divisor of j
    for (int i = 1; i < N; i++) {
        for (int j = i; j < N; j += i) {
            divisors[j].push_back(i);   // i divides j
        }
    }

    // Example: print divisors of numbers from 1 to 9
    for (int i = 1; i < 10; i++) {
        cout << "Divisors of " << i << " : ";
        for (int div : divisors[i]) {
            cout << div << " ";
        }
        cout << endl;
    }

    return 0;
}

### How this works
Outer loop i → acts as a potential divisor
Inner loop j = i, 2i, 3i... → all multiples of i
Since i | j, we add i to divisors[j]

### Complexity
Time: O(N log N)
Space: O(N log N) (because total stored divisors ≈ N log N)

## Sum of Divisors
const int N = 1e7 + 10;

// divisors[x] → stores all divisors of x
// sum[x]      → stores sum of all divisors of x
vector<int> divisors[N];
int sum[N];

int main() {

    // Build divisors and sum of divisors for every number
    for (int i = 1; i < N; i++) {
        for (int j = i; j < N; j += i) {
            divisors[j].push_back(i);  // i is a divisor of j
            sum[j] += i;               // add divisor i to sum[j]
        }
    }

    // Example: print divisors and sum for numbers 1 to 10
    for (int i = 1; i <= 10; i++) {
        cout << "Number: " << i << "\nDivisors: ";
        for (int d : divisors[i]) cout << d << " ";
        cout << "\nSum of divisors: " << sum[i] << "\n\n";
    }

    return 0;
}

## Complexity
Time: O(N log N)
Space: O(N log N) (due to storing divisors)