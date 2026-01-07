# Generate Parenthesis: Advanced Recursion and Backtracking

## Backtracking 
It is a recursive problem-solving technique where you:
Choose an option
Explore further (recursive call)
Undo the choice (backtrack) if it doesn’t lead to a solution
It is essentially DFS (Depth-First Search) with pruning.

### Common Backtracking Problems
Generate Parentheses
Permutations / Combinations
N-Queens
Sudoku

### Complexity
Worst case time complexity → Exponential
Space complexity = Recursion depth


### Generate Valid Paranthesis
#include <bits/stdc++.h>
using namespace std;

vector<string> valid;

void generate(string &s, int open, int close) {
    // base case
    if (open == 0 && close == 0) {
        valid.push_back(s);
        return;
    }

    // try adding '('
    if (open > 0) {
        s.push_back('(');
        generate(s, open - 1, close);
        s.pop_back(); // backtrack
    }

    // try adding ')'
    if (close > 0 && open < close) {
        s.push_back(')');
        generate(s, open, close - 1);
        s.pop_back(); // backtrack
    }
}

int main() {
    int n;
    cin >> n; // number of pairs

    string s = "";
    generate(s, n, n);

    for (auto &x : valid) {
        cout << x << endl;
    }
    return 0;
}
