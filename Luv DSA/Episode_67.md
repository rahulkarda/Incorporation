# Graph/Trees Full Overview

Graphs and Trees are fundamental data structures used to represent relationships between entities
They are widely used in competitive programming, system design, and real-world applications

## Graph / Tree Components
1. Representation
2. Traversal
3. Algorithms

## Representation
Graph representation defines how nodes and edges are stored in memory

### Adjacency Matrix
- 2D matrix of size N x N
- matrix[i][j] = 1 if there is an edge between i and j
- Uses more memory
- Fast edge lookup

### Adjacency List
- Array of vectors or vector of vectors
- Each index stores a list of connected nodes
- Memory efficient
- Most commonly used

## Traversal
Traversal means visiting all nodes in a graph or tree

### Depth First Search (DFS)
- Explores as deep as possible before backtracking
- Uses recursion or stack
- Used in:
  - Cycle detection
  - Connected components
  - Topological sort

### Breadth First Search (BFS)
- Explores level by level
- Uses queue
- Used in:
  - Shortest path in unweighted graphs
  - Level order traversal in trees

## Algorithms

### Dijkstra Algorithm
- Finds shortest path from a source node
- Works with non-negative weights
- Uses priority queue

### Bellman Ford Algorithm
- Finds shortest path from a source
- Handles negative weights
- Detects negative cycles

### Disjoint Set Union (Union Find)
- Maintains dynamic connectivity
- Supports:
  - Find
  - Union
- Used in Kruskal’s algorithm

### Minimum Spanning Tree (MST)
- Connects all nodes with minimum total edge weight
- Algorithms:
  - Kruskal
  - Prim

### Directed Acyclic Graph (DAG)
- Directed graph with no cycles
- Used in task scheduling and dependency resolution

### Topological Sort
- Linear ordering of nodes in a DAG
- Every directed edge u → v, u appears before v
- Implemented using:
  - DFS
  - BFS (Kahn’s Algorithm)

## Important Points
- Graphs model relationships
- Trees are special types of graphs
- Choice of representation affects performance
- Traversal is the foundation for all graph algorithms
- Advanced algorithms solve shortest paths, connectivity, and ordering



