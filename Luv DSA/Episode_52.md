# How to GENERATE SUBSETS using Bit Masking

## Subsets using Bit masks
For n elements, each subset can be uniquely represented by an n-bit mask, so there are 2^n masks ranging from 0 to (2^n)-1
Bitmasks range = 0 to (2^n) - 1
Total = 2^n masks

vector < vector < int > > subsets(vector< int >& nums) {
    int n = nums.size();
    int subset_ct = (1 << n);

    vector<vector<int>> subsets;

    for (int mask = 0; mask < subset_ct; mask++) {
        vector<int> subset;

        for (int i = 0; i < n; i++) {
            if ((mask & (1 << i)) != 0) {
                subset.push_back(nums[i]);
            }
        }

        subsets.push_back(subset);
    }

    return subsets;
}

## Complexity
Time - O(N*2^N) 
Space - O(N)