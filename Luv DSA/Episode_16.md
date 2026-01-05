# Prefix Sum + Hashing HARD Question

#include <bits/stdc++.h>
using namespace std;

int main() {
    int t;
    cin >> t;                      // number of test cases

    while (t--) {
        int n, q;
        cin >> n >> q;             // n = length of string, q = number of queries

        string s;
        cin >> s;                  // input string

        while (q--) {
            int l, r;
            cin >> l >> r;         // query range (1-based indexing)

            int hsh[26];           // frequency array for characters a-z
            for (int i = 0; i < 26; ++i) {
                hsh[i] = 0;        // initialize frequencies to 0
            }

            l--; 
            r--;                   // convert to 0-based indexing

            // count character frequencies in substring s[l..r]
            for (int i = l; i <= r; ++i) {
                hsh[s[i] - 'a']++;
            }

            int oddCt = 0;         // count of characters with odd frequency

            // check how many characters have odd count
            for (int i = 0; i < 26; ++i) {
                if (hsh[i] % 2 != 0)
                    oddCt++;
            }

            // palindrome rearrangement condition
            if (oddCt > 1)
                cout << "NO\n";    // cannot form palindrome
            else
                cout << "YES\n";   // can form palindrome
        }
    }

    return 0;
}


