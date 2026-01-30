# How to find Connected Components and Cycle in a Graph using DFS 

## Finding number of Connected Components

#include <bits/stdc++.h>
using namespace std;

const int N = 1e5 + 10;
vector<int> g[N];
bool vis[N];

void dfs(int vertex) {
    vis[vertex] = true;

    for (int child : g[vertex]) {
        if (vis[child]) continue;
        dfs(child);
    }
}

int main() {
    int n, e;
    cin >> n >> e;

    for (int i = 0; i < e; i++) {
        int x, y;
        cin >> x >> y;
        g[x].push_back(y);
        g[y].push_back(x);
    }

    int ct = 0;
    for (int i = 1; i <= n; i++) {
        if (vis[i]) continue;
        dfs(i);
        ct++;
    }

    cout << ct << endl;  // number of connected components
    return 0;
}

## Storing Connected Components

#include <bits/stdc++.h>
using namespace std;

vector< vector < int>> g;          // adjacency list
vector< int> vis;                // visited array
vector< vector< int>> cc;         // all connected components
vector< int> current_cc;         // current connected component

void dfs(int node) {
    vis[node] = 1;
    current_cc.push_back(node);

    for (int child : g[node]) {
        if (!vis[child]) {
            dfs(child);
        }
    }
}

int main() {
    int n, e;
    cin >> n >> e;

    g.resize(n + 1);
    vis.resize(n + 1, 0);

    // input edges
    for (int i = 0; i < e; i++) {
        int x, y;
        cin >> x >> y;
        g[x].push_back(y);
        g[y].push_back(x);
    }

    int ct = 0;

    // find connected components
    for (int i = 1; i <= n; i++) {
        if (vis[i]) continue;

        current_cc.clear();
        dfs(i);
        cc.push_back(current_cc);
        ct++;
    }

    // output count
    cout << ct << endl;

    // optional: print connected components
    /*
    for (auto component : cc) {
        for (int node : component) {
            cout << node << " ";
        }
        cout << endl;
    }
    */

    return 0;
}


## Finding a loop in a graph

Key idea:
If you visit an already visited node that is NOT the parent, a cycle exists


#include <bits/stdc++.h>
using namespace std;

vector< vector< int>> g;
vector< bool> vis;

bool dfs(int vertex, int parent) {
    vis[vertex] = true;

    for (int child : g[vertex]) {

        // ignore edge back to parent
        if (child == parent) continue;

        // visited and not parent -> cycle found
        if (vis[child]) return true;

        // DFS deeper
        if (dfs(child, vertex)) return true;
    }

    return false;
}

int main() {
    int n, e;
    cin >> n >> e;

    g.resize(n + 1);
    vis.assign(n + 1, false);

    for (int i = 0; i < e; i++) {
        int x, y;
        cin >> x >> y;
        g[x].push_back(y);
        g[y].push_back(x);
    }

    bool isLoopExists = false;

    for (int i = 1; i <= n; i++) {
        if (vis[i]) continue;

        if (dfs(i, -1)) {
            isLoopExists = true;
            break;
        }
    }

    cout << (isLoopExists ? "Cycle Exists" : "No Cycle") << endl;

    return 0;
}