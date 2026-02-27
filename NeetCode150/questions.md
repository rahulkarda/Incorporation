1. Contains Duplicate
## Trick:
Use a frequency (hash) array to count how many times each value appears
## Hint:
Store frequency of each number using its value as index
If any frequency becomes more than 1 → duplicate exists
## Code Snippet :
int h[100005] = {0};
for(int i=0;i<n;i++)
    if(++h[nums[i]] > 1){ cout<<"True"; return 0; }
cout<<"False";

## Duplicate Detection with Negative Values
### Trick:
Use an OFFSET to shift negative numbers into valid hash indexes.
### Hint:
Add a fixed OFFSET to every value before hashing so all indexes stay ≥ 0.
### Code Snippet:
const int OFFSET = 100000;
int h[200005] = {0};
for(int i=0;i<n;i++)
    if(++h[nums[i] + OFFSET] > 1){ cout<<"True"; return 0; }
cout<<"False";

Time Complexity: O(n)
Space Complexity: O(range) ≈ O(1) for constraints

2. Valid Anagram
## Trick:
Create two frequency arrays and compare them
Subtract 'a' from a character so 'a' maps to index 0, 'b' to 1, … 'z' to 25
## Hint:
Count characters of both strings separately
If both freq arrays are identical → anagram
## Code Snippet:
int h1[26]={0}, h2[26]={0};
for(char c:s) h1[c-'a']++; 
for(char c:t) h2[c-'a']++;
for(int i=0;i<26;i++)
    if(h1[i]!=h2[i]){ cout<<"False"; return 0; }
cout<<"True";

Time Complexity: O(n+m)
Space Complexity: O(26 + 26) → O(1)

3. Two Sum
### Trick:
Use a hash map to store value → index while traversing
### Hint:
For each number x, check if target - x already exists in map
If yes → you found the pair
### Code Snippet:
unordered_map<int,int> mp;
for(int i=0;i<n;i++){
    int need = target - nums[i];
    if(mp.count(need)){
        return {mp[need],i};
    }
    mp[nums[i]] = i;
}

Time Complexity: O(n) [if using unordered map]
Space Complexity: O(n)

## Two Sum (Sort + Two Pointers)
### Trick:
Sort the array and use two pointers
### Hint:
If sum < target → move left pointer
If sum > target → move right pointer
### Code Snippet:
sort(v.begin(), v.end());
int i=0, j=n-1;
while(i<j){
    int sum = v[i].first + v[j].first;
    if(sum == target) break;
    else if(sum < target) i++;
    else j--;
}

Time Complexity = O(n log n) [sort() takes O(n log n),Two pointer scan takes O(n)]
Space Complexity: O(1) [no extra space], O(n) (for distorted array - if interviewer disagrees) 

4. Valid Palindrome
### Trick:
Use two pointers from both ends and compare only alphanumeric characters
### Hint:
Skip characters that are not:
(a–z) , (A–Z) , (0–9)
Convert uppercase to lowercase using +32 or tolower() function
### Code Snippet:
int i=0, j=s.size()-1;
while(i<j){
    while(i<j && !((s[i]>='a'&&s[i]<='z') ||
                   (s[i]>='A'&&s[i]<='Z') ||
                   (s[i]>='0'&&s[i]<='9')))
        i++;
    while(i<j && !((s[j]>='a'&&s[j]<='z') ||
                   (s[j]>='A'&&s[j]<='Z') ||
                   (s[j]>='0'&&s[j]<='9')))
        j--;
    if(tolower(s[i]) != tolower(s[j]))
        return false;
    i++; j--;
}
return true;

Time Complexity: O(n)
Space Complexity: O(1)

5. Max Sub array sum with k window size
long long maximumSubarraySum(vector<int>& nums, int k) {
        set<int> s;
        int left = 0;
        long long int maxSum = 0;
        long long int curSum = 0;
        for(int right = 0; right<nums.size();right++){
            while(s.contains(nums[right]) || s.size()==k){
                curSum -= nums[left];
                s.erase(nums[left]);
                left++;
            }
            curSum += nums[right];
            s.insert(nums[right]);
            if(s.size()==k){
                maxSum = max(maxSum, curSum);
            }
        }
        return maxSum;
    }

6. Longest Substring Without Repeating Characters
int lengthOfLongestSubstring(string s) {
        set<char> st;
        int maxLen = 0;
        int left = 0;
        for(int right = 0; right<s.size();right++){
            while(st.contains(s[right])){
                st.erase(s[left]);
                left++;
            }
            st.insert(s[right]);
            maxLen = max(maxLen, right-left+1);
        }
        return maxLen;
    }