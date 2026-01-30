# Depth First Search | DFS 

## What is DFS
Depth First Search DFS is a graph traversal technique where we go as deep as possible before backtracking

### Graph Representation
We use an adjacency list to represent the graph

#include <bits/stdc++.h>
using namespace std;
const int N = 1e5 + 10;

vector<int> g[N];
bool vis[N];

### Visited Array Concept
Visited array keeps track of nodes that are already visited

Why visited array is needed:
Avoid infinite loops in cyclic graphs
Avoid revisiting the same node multiple times
Ensures correct traversal

### DFS Function Structure

void dfs(int vertex){
    /** Take action on vertex after entering the vertex */
    cout << vertex << endl;
    vis[vertex] = true;

    for(int child : g[vertex]){
        cout << "par " << vertex << ", child " << child << endl;
        if(vis[child]) continue;

        /** Take action on child before entering the child node */
        dfs(child);
        /** Take action on child after exiting child node */
    }

    /** Take action on vertex before exiting the vertex */
}

## Key DFS Actions Explained
Action after entering vertex
Used to mark visited
Used to print or process node

Action before entering child
Used for edge based logic
Useful in tree and graph problems

Action after exiting child
Used in subtree calculations
Used in DP on trees

## Main Function Graph Input

int main(){
    int n, m;
    cin >> n >> m;

    for(int i = 0; i < 9; ++i){
        int v1, v2;
        cin >> v1 >> v2;
        g[v1].push_back(v2);
        g[v2].push_back(v1);
    }
}

Graph is undirected
DFS must check visited before recursive call

## Use Cases of DFS
Connected components
Cycle detection
Tree traversal
Topological sort
Path finding

## Full Corrected DFS Code

#include <bits/stdc++.h>
using namespace std;

const int N = 1e5 + 10;
vector<int> g[N];
bool vis[N];

void dfs(int vertex){
    cout << vertex << endl;
    vis[vertex] = true;

    for(int child : g[vertex]){
        cout << "par " << vertex << ", child " << child << endl;
        if(vis[child]) continue;
        dfs(child);
    }
}

int main(){
    int n, m;
    cin >> n >> m;

    for(int i = 0; i < m; i++){
        int v1, v2;
        cin >> v1 >> v2;
        g[v1].push_back(v2);
        g[v2].push_back(v1);
    }

    dfs(1);
    return 0;
}

## Complexity
Time complexity : O(V+E) (Vertices, Edges)
Space complexity : O(N) due to recursion stack