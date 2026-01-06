# Replacing all header files with one header file
#include <bits/stdc++.h> includes almost all standard C++ headers at once

# Running for t test cases
int t;
cin>>t;
for(int i =0; i < t; i++){
    code
}

Best -
int t;
cin>>t;
while(t--){
    code
}

# Last x digits of a number N
last digit = N % 10^x
1 digit = N % 10
2 digit = N % 100

# Reverse a integer
int digit = n % 10;
int rev = 0;
rev = rev * 10 + digit;

# Toggle Case
ASCII ±32 Trick
if (s[i] >= 'A' && s[i] <= 'Z') s[i] += 32; // uppercase → lowercase
else if (s[i] >= 'a' && s[i] <= 'z') s[i] -= 32; // lowercase → uppercase

Bitwise XOR 32 Trick
if ((s[i] >= 'A' && s[i] <= 'Z') || (s[i] >= 'a' && s[i] <= 'z'))
    s[i] ^= 32;  // toggle case


## Reverse a string
string str_rev;
for (int i = str.size() - 1; i >= 0; --i) {
        str_rev.push_back(str[i]);   
}

## Check Palindrome
for (int i = 0; i < str.size()/2; i++)
    if (str[i] != str[str.size()-1-i]) return false;
return true;

## Last digit of a big number (String)
int last = s.back() - '0';

## First digit of a big number (String)
int first = s[0] - '0';

## Sum of digits (String)
int sum = 0;
for (char c : s)
    sum += c - '0';

## Palindrome Trick (Rearrangement is free, Each added character fixes one odd count)
Minimum cost = max(0, number_of_odd_frequencies − 1)
Palindrome allows at most one odd frequency

int freq[26] = {0};
for (char c : s) freq[c - 'a']++;

int odd = 0;
for (int i = 0; i < 26; i++)
    if (freq[i] % 2) odd++;

cout << max(0, odd - 1);

## Matrix rowSum and colSum
int rowSum = 0, colSum = 0;
for(int j = 0; j < m; j++) rowSum += arr[i][j];   // sum of row i
for(int j = 0; j < n; j++) colSum += arr[j][i];   // sum of column i

## Rotate array by one
int last = arr[n-1];  // Save the last element
    
// Shift elements to the right by one position
    for (int i = n-1; i > 0; i--) {
        arr[i] = arr[i-1];
    }
    
// Put the last element at the beginning
    arr[0] = last;

## Lowercase & Uppercase
if (c >= 'a' && c <= 'z')
    c -= 32;
else if (c >= 'A' && c <= 'Z')
    c += 32;

## Toggle case (Bitwise)
c = c ^ 32;

## Convert char to int
int digit = s[i] - '0'

## Prime Number
for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
}
return true;

## XOR Trick – Find the Single Number (Without Hash for negative numbers)
int ans = 0;
for(int i=0; i < nums.size() ; i++){
    ans = ans ^ nums[i];
}

ans ^= nums[i];   // same as: ans = ans ^ nums[i]

x ^ x = 0 → duplicates cancel out
x ^ 0 = x → unique number remains
XOR is order independent
Time: O(n)
Space: O(1)
Works with negative numbers

## Frequency Array and Prefix
| Array       | Meaning    | Use                   |
| ----------- | ---------- | --------------------- |
| `freq[x]`   | count of x | existence, duplicates |
| `prefix[x]` | count ≤ x  | range queries, rank   |

## Descending Map Trick (greater<int>)
Keys sorted in descending order instead of default ascending
map < int, ValueType, greater < int >> m; 


