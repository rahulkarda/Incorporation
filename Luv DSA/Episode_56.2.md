# Leetcode SuperPow : Large Exp, ETF & Euler's Theorem

## Concept
int binExp(int a, long long b, int m) {
    int ans = 1;
    while (b > 0) {
        if (b & 1) {
            ans = (ans * 1LL * a) % m;
        }
        a = (a * 1LL * a) % m;
        b >>= 1;
    }
    return ans;
}

int main() {
    int M = 1000000007;   // example modulus

    // 50^(64^32) % M
    cout << binExp(50, binExp(64, 32, M-1), M);

    return 0;
}

## Problem
Your task is to calculate ab mod 1337 where a is a positive integer and b is an extremely large positive integer given in the form of an array
Example 1:
Input: a = 2, b = [3]
Output: 8

Example 2:
Input: a = 2, b = [1,0]
Output: 1024

Example 3:
Input: a = 1, b = [4,3,3,8,5,2]
Output: 1

## Code
int mod = 1337;

    int binExp(int a, int b) {
        int res = 1;
        a %= mod;
        while (b) {
            if (b & 1) res = res * a % mod;
            a = a * a % mod;
            b >>= 1;
        }
        return res;
    }

    int superPow(int a, vector<int>& b) {
        int res = 1;
        for (int digit : b) {
            res = binExp(res, 10) * binExp(a, digit) % mod;
        }
        return res;
    }