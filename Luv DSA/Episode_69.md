# How To Represent Trees and Graphs in Code | Adjacency Matrix & List

## Adjacency Matrix
An adjacency matrix is a 2D array used to represent a graph or tree
a[i][j] = w

i → source vertex
j → destination vertex
w → edge weight
0 → no edge

### Example
Vertices (V) = 3 → {0, 1, 2}
Edges (E) = 2

Edges shown:
0 → 1 (weight = 2)
2 → 1 (weight = 3)

Adjacency Matrix Representation:
     0  1  2
   ---------
0 |  0  2  0
1 |  0  0  0
2 |  0  3  0

Meaning:
a[0][1] = 2 → edge from 0 to 1 with weight 2
a[2][1] = 3 → edge from 2 to 1 with weight 3

All other entries are 0 → no edge

### Directed vs Undirected
Directed Graph (your image)
a[i][j] ≠ a[j][i]

Undirected Graph
a[i][j] = a[j][i]

## Input in form of Adjacency Matrix
const int N = 1e3 + 10;
int graph[N][N];

int main() {
    int n, m;
    cin >> n >> m;

    for (int i = 0; i < m; ++i) {
        int v1, v2;
        cin >> v1 >> v2;
        graph[v1][v2] = 1;
        graph[v2][v1] = 1;
    }
}

Space Complexity: O(N^2)
If N = 10^6, matrix can't be formed

## Adjacency List 
An adjacency list represents a graph by storing, for each vertex, a list of all vertices directly connected to it

Each node keeps a list of its neighbors
Efficient for sparse graphs
Uses much less memory than adjacency matrix

Example (undirected graph)
Edge: 1 3
→ 1 is connected to 3
→ 3 is connected to 1

const int N = 1e3 + 10;
vector<int> graph[N];

### Input in form of Adjacency List
int main() {
    int n, m;
    cin >> n >> m;

    for (int i = 0; i < m; ++i) {
        int v1, v2;
        cin >> v1 >> v2;

        // undirected graph
        graph[v1].push_back(v2);
        graph[v2].push_back(v1);
    }
}

Space Complexity
Adjacency List: O(N + M) [O(V+E)]

## Adjanency Matrix and Adjanency List with Weights

const int N = 1e3 + 10;
int graph1[N][N];
vector< pair< int,int >> graph2[N];

int main() {
    int n, m;
    cin >> n >> m;
    for (int i = 0; i < m; ++i) {
        int v1, v2, wt;
        cin >> v1 >> v2 >> wt;

        graph1[v1][v2] = wt;
        graph1[v2][v1] = wt;

        graph2[v1].push_back({v2, wt});
        graph2[v2].push_back({v1, wt});
    }
}

Complexity
Adjacency Matrix
Space: O(N²)
Use only when N ≤ 1000

Adjacency List
Space: O(N + M)
Best for large graphs (10^5, 10^6)

## Adjacency Matrix vs Adjacency List

### Adjacency Matrix
Pros:
O(1) edge check
graph[u][v] → instant
Simple to implement
Best for dense graphs
Easy for Floyd–Warshall, transitive closure

Cons:
Huge memory usage → O(N²)
Wastes space for sparse graphs
Not scalable for N ≥ 10⁴
Iterating neighbors takes O(N)

When to use:
N ≤ 1000
Graph is dense
You frequently check if an edge exists

### Adjacency List
Pros:
Memory efficient → O(N + M)
Scales to large graphs
Fast traversal (DFS/BFS)
Required for Dijkstra, Prim, Kruskal

Cons:
Edge existence check: O(deg(u))
Slightly more complex than matrix
Harder to use for some DP-style algorithms

When to use:
Sparse graphs
N up to 10⁵ or more
Real-world networks (roads, social graphs)

## Edge Check and weight (i,j connected ?, i,j > wt ?)

### WITHOUT WEIGHT (Unweighted graph)

Adjacency Matrix:
int graph[N][N];

Meaning:
graph[i][j] == 1 → edge exists
graph[i][j] == 0 → no edge

Usage:
if (graph[i][j] == 1) {
    // i and j are connected
}

Fast edge check
Cannot store weight

Adjacency List:
vector<int> graph[N];

Meaning:
graph[i] stores all neighbors of i

Usage:
for (int child : graph[i]) {
    if (child == j) {
        // i and j are connected
    }
}

Memory efficient
No weight info

### WITH WEIGHT (Weighted graph)

Adjacency Matrix:
int graph[N][N];

Meaning:
graph[i][j] = wt → edge with weight
graph[i][j] = 0 → no edge

Usage:
if (graph[i][j] != 0) {
    int wt = graph[i][j];
}

Direct weight lookup
Still O(N²) space

Adjacency List (BEST PRACTICE):
vector< pair< int,int >> graph[N];

Meaning:
{neighbor, weight}

Usage:
for (pair<int,int> child : graph[i]) {
    if (child.first == j) {
        int wt = child.second;
        // connected with weight wt
    }
}

Stores weight
O(N + M) memory
Used in Dijkstra, Prim, Kruskal