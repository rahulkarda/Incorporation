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

## Frequency Array (ASCII Trick)
Use an array of size 256 to store character counts
Index = ASCII value of character
Loop from 0 → 255 to handle lower ASCII tie-breaking
Update answer only when freq[i] > maxFreq

int freq[256] = {0};
freq[s[i]]++;

Rule: Lower ASCII wins automatically if frequencies are equal

## Counting Occurrences Using lower_bound & upper_bound
Works for: array, vector, set, map (sorted)
lower_bound and upper_bound return an iterator, not the value itself
sort(v.begin(), v.end());              // sort vector or array

auto lb = lower_bound(v.begin(), v.end(), val);  // first element >= val
auto ub = upper_bound(v.begin(), v.end(), val);  // first element > val

int count = ub - lb;                   // number of times val occurs
### Time Complexity: O(log N)

## Integer sqrt
Binary search largest r where r*r ≤ x → mid*mid<=x? ans=mid, search right; else search left → O(log x)
int low = 0, high = x, ans = 0;
    while(low <= high) {
        int mid = low + (high - low) / 2;
        if((long long)mid*mid <= x) { ans = mid; low = mid+1; }
        else high = mid-1;
    }

## Binary Search (Mid calculation)
Always compute mid as:
mid = lo + (hi - lo) / 2
Reason: Prevent overflow while keeping same midpoint and Works for any lo

## For Binary Search in 2D Array
If matrix is fully sorted like Leetcode "Search a 2D Matrix":
int mid = low + (high - low) / 2;
int low = 0;
int high = m*n - 1;

And convert mid:
int row = mid / n;
int col = mid % n;

If matrix is:
vector<vector<int>> matrix;

Then:
int m = matrix.size();        // number of rows
int n = matrix[0].size();     // number of columns

if (matrix.empty() || matrix[0].empty()){
            return false;
        }
        int m = matrix.size();
        int n = matrix[0].size();
        int low = 0, high = m*n-1;
        while(low<=high){
            int mid = low + (high-low)/2;
            int row = mid/n;
            int col = mid%n;
            
            if(matrix[row][col] == target){
                return true;
            }else if (matrix[row][col] > target){
                high = mid - 1;
            }else{
                low = mid + 1;
            }
        }

## Rotated sorted array with duplicates
If duplicates block decision:
nums[low] == nums[mid] == nums[high]
Shrink both sides (low++, high--), rest same code for binary search

## Binary Search Trick
Problem Type	        Loop Condition
Searching value	        low <= high
Shrinking to 1 index	low < high