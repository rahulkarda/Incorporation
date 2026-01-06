# Balanced Brackets Matching: Easiest Code using Stack

## Problem
Check if a given String of parentheses or brackets is a balanced string or not using Stacks in C++ STL

## Approach - 1
#include <bits/stdc++.h>
using namespace std;

unordered_map<char, int> symbols = {
    {'[', -1}, {'(', -1}, {'{', -1},
    {']', 1},  {')', 1},  {'}', 1}
};

string isBalanced(string s) {
    stack<char> st;
    for (char bracket : s) {
        if (symbols[bracket] < 0) {
            st.push(bracket);
        } else {
            if (st.empty()) return "NO";
            char top = st.top();
            st.pop();
            if (symbols[top] + symbols[bracket] != 0) return "NO";
        }
    }
    return st.empty() ? "YES" : "NO";
}

int main() {
    int n; 
    cin >> n;
    while (n--) {
        string s; 
        cin >> s;
        cout << isBalanced(s) << "\n";
    }
    return 0;
}

## Approach - 2
#include <bits/stdc++.h>
using namespace std;

string isBalanced(const string& s) {
    stack<char> st;
    for (char c : s) {
        if (c == '(' || c == '[' || c == '{') {
            st.push(c);
        } else {
            if (st.empty()) return "No";
            char top = st.top();
            st.pop();
            if ((c == ')' && top != '(') ||
                (c == ']' && top != '[') ||
                (c == '}' && top != '{'))
                return "No";
        }
    }
    return st.empty() ? "Yes" : "No";
}

int main() {
    int n; cin >> n;
    while (n--) {
        string s; cin >> s;
        cout << isBalanced(s) << "\n";
    }
    return 0;
}
