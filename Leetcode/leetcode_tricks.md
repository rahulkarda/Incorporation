## Moore's Voting Algorithm
Moore’s Voting Algorithm (a.k.a. Boyer–Moore Majority Vote Algorithm) finds the majority element in an array — an element that appears more than n/2 times
### Trick:
If an element is truly in majority, it will survive all cancellations with other elements
int majorityElement(vector<int>& a) {
    int cnt = 0, cand = -1;

    for(int x : a){
        if(cnt == 0) cand = x;
        cnt += (x == cand) ? 1 : -1;
    }

    // verify
    cnt = 0;
    for(int x : a) if(x == cand) cnt++;

    if(cnt > a.size()/2) return cand;
    return -1; // no majority
}

### Complexity
Time complexity - O(n)
Space complexity - O(1)

## Rotation of a string
If goal is a rotation of s, then:
goal must be a substring of s + s
bool rotateString(string s, string goal) {
    if(s.size() != goal.size()) return false;
    string t = s + s;
    return t.find(goal) != string::npos;
}
### Complexity
Time: O(n)
Space: O(n)

## Search in Rotated Sorted Array
One half is always sorted
At any mid:
Left half sorted if nums[l] <= nums[mid]
Otherwise right half is sorted

int mid = lo + (hi - lo) / 2; //important 

 int l = 0, r = a.size()-1;

    while(l <= r){
        int mid = l + (r-l)/2;

        if(a[mid] == target) return mid;

        if(a[l] <= a[mid]) { // left sorted
            if(a[l] <= target && target < a[mid])
                r = mid-1;
            else
                l = mid+1;
        }
        else { // right sorted
            if(a[mid] < target && target <= a[r])
                l = mid+1;
            else
                r = mid-1;
        }
    }
    return -1;

## Buy and Sell Stock
Track the minimum price so far and calculate profit if you sell today

class Solution {
public:
    int maxProfit(vector<int>& prices) {
        int minPrice = prices[0];
        int maxProfit = 0;

        for (int i = 1; i < prices.size(); i++) {
            minPrice = min(minPrice, prices[i]);               // best buy so far
            maxProfit = max(maxProfit, prices[i] - minPrice); // best sell today
        }

        return maxProfit;
    }
};

Complexity
Time: O(n)
Space: O(1)

## Two Sum II – Input Array Is Sorted
Use two pointers, one at the start and one at the end

Complexity
Time	O(n)
Space	O(1)

## Product of Array Except Self
Prefix and Suffix Products
For each index i:
result[i] = (product of all elements before i) * (product of all elements after i)
No division needed, works even if array contains zeros

int n = nums.size();
vector<int> left(n,1), right(n,1), ans(n);

// build prefix product
for(int i = 1; i < n; i++){
    left[i] = left[i-1] * nums[i-1];
}

// build suffix product
for(int i = n-2; i >= 0; i--){
    right[i] = right[i+1] * nums[i+1];
}

// multiply prefix and suffix
for(int i = 0; i < n; i++){
    ans[i] = left[i] * right[i];
}
return ans;

## Complexity
O(n)
O(n)

## Single Number
Use XOR to cancel out pairs
int ans = 0;
for(int x : arr)
    ans ^= x;
return ans;

Complexity
Time: O(N)
Space: O(1)

## Count frequency of char
unordered_map<char, int> freq;

    // Count frequency
    for (char ch : str) {
        freq[ch]++;
    }

## Fibonacci with Memoization
unordered_map<int,int> memo;

int fib(int n){
    if(n<=1){
        return n;
    }
    if(memo.find(n) != memo.end()){
        return memo[n];
    }
    memo[n] = fib(n-1) + fib(n-2);
    return memo[n];
}

## Fibonaci without recursion (Bottom-Up Dynamic Programming)
Loop + 2 variables

long long fib(int n) {
    if(n <= 1) return n;

    vector<long long> dp(n+1);
    dp[0] = 0;
    dp[1] = 1;

    for(int i = 2; i <= n; i++)
        dp[i] = dp[i-1] + dp[i-2];

    return dp[n];
}

## Count frequency of String in Array
vector<string> arr = {"yash", "rahul", "rahul", "ayan"};
    
    unordered_map<string, int> freq;

    // Count frequency
    for (string name : arr) {
        freq[name]++;
    }

## Maximum Subarray (Kadane's Algorithm)
int maxSubArray(vector<int>& nums) {
    int curr = nums[0], best = nums[0];
    for(int i = 1; i < nums.size(); i++){
        curr = max(nums[i], curr + nums[i]);
        best = max(best, curr);
    }
    return best;
}

