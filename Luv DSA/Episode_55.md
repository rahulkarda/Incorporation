# Large Exponentiation using Binary Multiplication

## If a <= 10^18,  M <= 10^9

const int M = 1e9+7;

long long binExp(long long a, int b) {
    a %= M;
    long long ans = 1;

    while (b > 0) {
        if (b & 1) {
            ans = (ans * 1LL * a) % M;
        }
        a = (a * 1LL * a) % M;
        b >>= 1;
    }

    return ans;
}

## If M <= 10^18

long long M;

long long binMultiply(long long a, long long b){
    long long res = 0;
    a %= M;

    while(b > 0){
        if(b & 1)
            res = (res + a) % M;
        a = (a + a) % M;
    }
}

long long binMultiply(long long a, long long b, long long M) {
    long long ans = 0;
    a %= M;

    while (b > 0) {
        if (b & 1) {
            ans = (ans + a) % M;
        }
        a = (a + a) % M;
        b >>= 1;
    }
    return ans;
}

### Time Complexity
O((log n)^2)