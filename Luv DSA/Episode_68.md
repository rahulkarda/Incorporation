# Trees / Graph Terminology

Vertices/Edges
Undirected/Directed Graphs
Connected Components
Strongly Connected Components
Height & Depth in a Tree
Root/Child/Parents/ Leaf Nodes in a tree

## Basic Graph and Tree Concepts
Vertex
A vertex is a node or point in a graph used to store data or represent an entity

Edge
An edge is a connection between two vertices in a graph

Graph
A graph is a collection of vertices and edges that represent relationships between nodes

Unidirectional and Bidirectional Edge
A unidirectional edge allows movement in only one direction
A bidirectional edge allows movement in both directions

Tree
A tree is a special type of graph with no cycles and is always connected

## n nodes, n-1 edges rule
A tree with n nodes always has exactly n-1 edges
If the number of edges becomes n or more, a cycle is formed and it is no longer a tree

## Undirected Graph
Edges have no direction
Connection works both ways

Example
A — B — C
|         |
D — — — — 

A is connected to B
B is connected to A

Properties:
Edges are bidirectional
Degree = number of connected edges
No in degree or out degree
Traversal is symmetric

Real World Examples:
Friendship networks
Road networks
Peer to peer connections
Social graphs

## Directed Graph
Edges have a direction
Connection works one way

Example:
A → B → C
↑
D

A can reach B
B cannot reach A

Properties:
Edges are directional
Has in degree and out degree
Reachability matters
Supports cycles and DAGs

Real World Examples:
Web links
Dependency graphs
Workflow pipelines
Access control systems

### Directed Cyclic Graph
A directed cyclic graph has at least one cycle
You can start at a node and return to the same node by following edge directions

Example
A → B → C
↑         ↓
└─────────┘

Cycle exists
A → B → C → A

Properties:
Contains cycles
No valid topological ordering
Can cause infinite loops if not handled
Common in dependency bugs

Real World Examples:
Circular dependencies in services
Deadlocks
Feedback loops

### Directed Acyclic Graph (DAG)
A directed acyclic graph has no cycles
You can never come back to the same node by following directions

Example:
A → B → C
A → D → E

No cycles present

Properties:
No cycles
Topological sorting is possible
Clear dependency order
Widely used in systems design

Real World Examples:
Build systems (Maven, Gradle)
Task scheduling
Workflow engines
Git commit history
Data pipelines

## Strongly Connected Component
A strongly connected component is a maximal group of vertices in a directed graph where
Every vertex is reachable from every other vertex

Formal Definition:
In a directed graph G
Vertices u and v are in the same SCC if
u → v  AND  v → u

Example
A → B → C
↑   ↓
└── D

SCCs are
{A, B, C, D}
All nodes can reach each other

## Forest
A forest is a collection of disjoint trees

In simple terms:
Multiple trees together form a forest

Formal Definition:
A forest is an acyclic graph
Each connected component of a forest is a tree

Example
Tree 1        Tree 2

A             D
| \           |
B  C          E

Together they form a forest

Key Properties:
No cycles
Can be disconnected
Each component is a tree
Number of edges < number of vertices

## Tree Concepts 

### Root
The root is the topmost node of a tree
It has no parent

Example

        A  ← root
       / \
      B   C

### Subtree
A subtree is a tree formed by any node and all of its descendants

Example
Subtree rooted at B

      B
     / \
    D   E

### Leaf Node
A leaf node is a node with no children

Example

D, E, C are leaf nodes

### Height
Height of a node
Number of edges on the longest downward path to a leaf

#### Height of tree
Height of the root node

Example:
A
|
B
|
C

Height of tree = 2

### Depth
Depth of a node
Number of edges from the root to that node

Root depth = 0

Example:
A
|
B
|
C

Depth of C = 2

### Height vs Depth
Height
Measured downwards
Depends on subtree

Depth
Measured upwards
Depends on root

## LCA (Lowest Common Ancestor)
LCA of two nodes is the lowest node in the tree that is an ancestor of both

LCA Example:
        A
       / \
      B   C
     / \
    D   E

LCA of D and E = B
LCA of D and C = A

Why LCA Matters:
Used in tree queries
File systems
Network routing
Competitive programming