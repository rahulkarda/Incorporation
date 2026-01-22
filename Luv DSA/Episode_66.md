# Inclusion Exclusion with Practice Question

# Inclusion Exclusion Principle (IEP)

The Inclusion Exclusion Principle is used to count elements correctly when
multiple sets overlap

## Two Sets)=
For two sets A and B:
|A ∪ B| = |A| + |B| − |A ∩ B|

Explanation:
Elements common to both A and B are counted twice, so we subtract the
intersection once.

## Three Sets
For three sets A, B, and C:

|A ∪ B ∪ C| =
|A| + |B| + |C|
− |A ∩ B|
− |A ∩ C|
− |B ∩ C|
+ |A ∩ B ∩ C|

Pattern:
Add single sets  
Subtract pairwise intersections  
Add triple intersection  

## General Formula (n Sets)
For sets S1, S2, ..., Sn:

|⋃ Si| =
Σ |Si|
− Σ |Si ∩ Sj|
+ Σ |Si ∩ Sj ∩ Sk|
− ...
+ (−1)^(n+1) |S1 ∩ S2 ∩ ... ∩ Sn|

Rule:
Odd-sized intersections are added  
Even-sized intersections are subtracted  

## Common Competitive Programming Applications

### Counting numbers divisible by given numbers

Example:
Count numbers ≤ 100 divisible by 2 or 5

|2| = floor(100 / 2) = 50  
|5| = floor(100 / 5) = 20  
|2 ∩ 5| = floor(100 / 10) = 10  

Answer:
50 + 20 − 10 = 60

## Inclusion Exclusion using Bitmasking
Used when number of sets is small (usually ≤ 20)

C++ Example:

#include <bits/stdc++.h>
using namespace std;

long long lcm(long long a, long long b) {
    return a / __gcd(a, b) * b;
}

int main() {
    int n;
    long long N;
    cin >> n >> N;

    vector<int> arr(n);
    for (int i = 0; i < n; i++) cin >> arr[i];

    long long ans = 0;

    for (int mask = 1; mask < (1 << n); mask++) {
        long long cur_lcm = 1;
        int bits = __builtin_popcount(mask);

        for (int i = 0; i < n; i++) {
            if (mask & (1 << i)) {
                cur_lcm = lcm(cur_lcm, arr[i]);
            }
        }

        if (bits % 2 == 1)
            ans += N / cur_lcm;
        else
            ans -= N / cur_lcm;
    }

    cout << ans << endl;
}

## When to Use Inclusion Exclusion
Use Inclusion Exclusion when:
Multiple conditions overlap
Counting with OR conditions
Avoiding double counting
Constraints allow subset enumeration

## Sign Rule Summary
Intersection size | Sign
1 set             | +
2 sets            | −
3 sets            | +
4 sets            | −

Rule:
Odd number of sets → add  
Even number of sets → subtract  

## Problem
Problem
Our Monk visits a neighbourhood school to teach kids, once a week. This week, they are studying the famous novel "The Three Musketeers" by Alexandre Dumas. As Monk is a fun teacher, he wants to enact a scene from the novel and hence, must choose 3 children from the class as the musketeers
There are N children in his class. Monk is given the list of names of the students. Help Monk find the number of ways in which he can choose the musketeers, such that the names of the three children have atleast a vowel in common i.e. the names must have atleast one of ('a', 'e', 'i', 'o', 'u') in common. Two ways are considered different only if atleast one of the chosen student is different

Input:
The first line consists of integer T. T testcases follow. The first line of each testcase consists of an integer N, denoting the number of children. It is followed by N lines, wherein each line is a string having only lowercase alphabets ('a'-'z') without spaces, denoting the names of children. A name can have a maximum length of 15 characters

Output:
For each testcase, print the answer in a single line

## Approach
For each name, find the set of distinct vowels
Convert that set into a string of vowels (like "ae", "iou", etc.)
For each string, generate all non-empty subsets of its vowels
Use a hashmap to count how many names contain each vowel-subset
Apply Inclusion–Exclusion:
odd size subset → add C(freq, 3)
even size subset → subtract C(freq, 3)

## Code
#include <bits/stdc++.h>
using namespace std;

bool isVowel(char ch) {
    return (ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u');
}

// Subset generation exactly like image
vector<string> subsets(string s) {
    int sz = s.size();
    vector<string> ans;

    for (int mask = 1; mask < (1 << sz); mask++) {
        string subset = "";
        for (int bit = 0; bit < sz; bit++) {
            if (mask & (1 << bit)) {
                subset.push_back(s[bit]);
            }
        }
        ans.push_back(subset);
    }
    return ans;
}

long long C3(long long x) {
    if (x < 3) return 0;
    return x * (x - 1) * (x - 2) / 6;
}

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int T;
    cin >> T;

    while (T--) {
        int N;
        cin >> N;

        unordered_map<string, long long> hsh;

        for (int i = 0; i < N; i++) {
            string name;
            cin >> name;

            set<char> distinct_vowels;
            for (char ch : name) {
                if (isVowel(ch)) {
                    distinct_vowels.insert(ch);
                }
            }

            if (distinct_vowels.empty()) continue;

            // convert set to string
            string vowel_str = "";
            for (char v : distinct_vowels)
                vowel_str.push_back(v);

            // generate all vowel subsets
            vector<string> all_subsets = subsets(vowel_str);

            for (string sub : all_subsets) {
                hsh[sub]++;
            }
        }

        long long ans = 0;

        // Inclusion–Exclusion
        for (auto &it : hsh) {
            int sz = it.first.size();
            long long cnt = it.second;

            if (sz % 2 == 1)
                ans += C3(cnt);
            else
                ans -= C3(cnt);
        }

        cout << ans << "\n";
    }

    return 0;
}
