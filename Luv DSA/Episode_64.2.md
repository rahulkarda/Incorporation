# All Sieve Concepts in ONE Medium Hard Question 

## Code
#include <bits/stdc++.h>
using namespace std;

const int N = 1e6 + 10;

int hp[N];
int marked[N];
int hsh[N];

/* returns DISTINCT prime factors of num */
vector<int> calculatePrimeFactors(int num)
{
    vector<int> ans;
    while (num > 1)
    {
        int p = hp[num];
        ans.push_back(p);
        while (num % p == 0)
            num /= p;
    }
    return ans;
}

int main()
{

    /* Sieve for highest prime factor */
    for (int i = 2; i < N; i++)
    {
        if (hp[i] == 0)
        {
            for (int j = i; j < N; j += i)
                hp[j] = i;
        }
    }

    int n, q;
    cin >> n >> q;

    for (int i = 0; i < n; i++)
    {
        int x;
        cin >> x;
        hsh[x]++;
    }

    marked[1] = 1;

    /* Build marked[] */
    for (int i = 2; i < N; i++)
    {
        if (hsh[i])
        {
            for (long long j = i; j < N; j *= i)
                marked[j] = 1;
        }
    }

    while (q--)
    {
        int x;
        cin >> x;

        vector<int> pf = calculatePrimeFactors(x);
        bool ok = false;

        for (int i = 0; i < (int)pf.size(); i++)
        {
            for (int j = i; j < (int)pf.size(); j++)
            {
                long long product = 1LL * pf[i] * pf[j];
                if (product > x) continue;
                if (x % product != 0) continue;

                int rem = x / product;
                if (marked[rem])
                {
                    ok = true;
                    break;
                }
            }
            if (ok) break;
        }

        cout << (ok ? "YES\n" : "NO\n");
    }

    return 0;
}

## Time Complexity
Sieve: O(N log log N)

Each query:
Prime factor extraction: O(log X)

Pair checking: at most 7 × 7 = 49 operations
Overall very fast for constraints