# Subset Generation using Recursion and backtracking

## For n elements, there are 2^n subsets

vector < vector < int >> subsets;

void generate(vector < int > &subset, int i, vector < int > &nums) {
    if (i == nums.size()) {
        subsets.push_back(subset);
        return;
    }

    // ith element NOT included
    generate(subset, i + 1, nums);

    // ith element INCLUDED
    subset.push_back(nums[i]);
    generate(subset, i + 1, nums);
    subset.pop_back();  // backtrack
}