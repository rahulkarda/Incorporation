# Next Greater Element using Stacks

#include <bits/stdc++.h>
using namespace std;

int main() {
    int n;
    cin >> n;
    vector<int> vt(n);
    for (int i = 0; i < n; i++) cin >> vt[i];

    vector<int> nge(n, -1);   // default NGE = -1
    stack<int> s;             // store indices

    for (int i = 0; i < n; i++) {
        while (!s.empty() && vt[i] > vt[s.top()]) {
            nge[s.top()] = vt[i];
            s.pop();
        }
        s.push(i);
    }

    for (int i = 0; i < n; i++) {
        cout << vt[i] << " " << nge[i] << "\n";
    }

    return 0;
}
