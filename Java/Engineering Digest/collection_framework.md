# Why do we need Collection Framework?
1. Arrays have fixed size

Once created, size cannot grow or shrink
But in real applications, data is dynamic

Example:
users list increases
orders list changes
cart items change

Collections like ArrayList grow automatically

2. Arrays store only homogeneous data (mostly)

Arrays are type-restricted

Collection framework supports generics easily:
List<String> names = new ArrayList<>();

So type safety is better

3. No ready-made methods in arrays

In arrays, you manually implement:
insertion
deletion
searching
sorting

Collections provide built-in methods like:
add()
remove()
contains()
sort()

4. Collections support multiple data structures

Different use cases require different structures:
ArrayList → fast random access
LinkedList → fast insertion/deletion
HashSet → unique elements
HashMap → key-value pairs
PriorityQueue → min/max element quickly

Arrays give only one structure

5. Dynamic memory management

Collections internally manage memory resizing
Example: ArrayList increases capacity automatically

6. Supports advanced features like Iterators

Collections provide Iterator for traversal
Iterator<Integer> it = list.iterator();

This avoids index-based loop complexity

7. Better performance choices

Collections give options based on performance:

Example:
Need fast search? → HashMap
Need ordered data? → TreeMap
Need insertion order? → LinkedHashMap

Arrays don’t give flexibility

8. Standardization

Collection Framework provides a common interface-based structure:
List
Set
Queue
Map

So code becomes reusable and consistent

Example: you can easily switch implementation:
List<Integer> list = new ArrayList<>();
// later change to:
List<Integer> list = new LinkedList<>();

## Map part of Collection Framework?
Map is part of Java Collections Framework but it is not part of the Collection interface hierarchy because Collection stores single elements, whereas Map stores key-value pairs
Hence Map does not extend Collection

## Array vs Collection
| Point   | Arrays               | Collections                        | Example                                                                                                      |
| ------- | -------------------- | ---------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Size    | Fixed                | Growable                           | `int[] a = new int[3];`  vs  `List<Integer> l = new ArrayList<>(); l.add(10); l.add(20);`                    |
| Memory  | Less                 | More                               | Array stores values directly, Collection stores objects + internal structure (resizing, hashing, nodes etc.) |
| Speed   | Faster               | Slightly slower                    | `a[2]` is direct access, `list.get(2)` has extra overhead                                                    |
| Data    | Primitives + Objects | Only Objects                       | `int[] a = {1,2};` ✅ but `List<int>` ❌, only `List<Integer>` ✅                                             |
| Type    | Mostly same type     | Same type (generics) / mixed (raw) | `String[] s={"A","B"};` vs `ArrayList x=new ArrayList(); x.add(10); x.add("Rahul");`                         |
| Methods | Very few             | Many built-in                      | Array: `a.length` only, Collection: `add(), remove(), contains(), size()`                                    |
| DS      | Only Array           | Many DS                            | `ArrayList`, `LinkedList`, `HashSet`, `HashMap`, `PriorityQueue`                                             |


## Collection
If we want to represent a group of individual objects as a single entity then we should go for Collection

## Collection Framework
It defines several classes and interfaces which can be used to represent a group of objects as a single entity

## Java Vs C++ (Equivalent Terminology)
| Java                 | C++                             |
| -------------------- | ------------------------------- |
| Collection           | Container                       |
| Collection Framework | STL (Standard Template Library) |

## 9 Key interfaces of Collection Framework

1. Collection Interface
If we want to represent a group of individual objects as a single entity, we use Collection
It defines the common methods that almost all collections need, like:
add()
remove()
size()
isEmpty()
contains()
iterator()

Collection is the root interface for:
List
Set
Queue

But remember
Map is NOT a child of Collection

Important Note:
"There is no concrete class which implements Collection directly"

Meaning:
No class like MyCollection directly implements Collection

Instead, classes implement its subinterfaces:

Example:
ArrayList implements List
HashSet implements Set
PriorityQueue implements Queue

All indirectly implement Collection

2. List Interface 
List is child interface of Collection

Meaning:
Collection  ->  List -> ArrayList and Linked List (Vector -> Stack [Legacy version])

So List extends Collection

Use List when:
Duplicates are allowed
Insertion order is preserved
Elements remain in the same order as inserted
Index-based access is supported

3. Set Interface
Set is child interface of Collection

Collection -> Set -> HashSet -> LinkedHashSet

Duplicates are NOT allowed
Insertion order not preserved

Insertion Order:
It depends on which Set implementation you use

Set Type	Duplicates	Insertion Order
HashSet	        No	        No
LinkedHashSet	No	        Yes
TreeSet         No	        No (sorted order)

4. SortedSet Interface
SortedSet is child interface of Set
Collection -> Set -> SortedSet

Duplicates are NOT allowed
Elements are stored in sorted order
SortedSet maintains elements in ascending order by default

5. NavigableSet Interface
NavigableSet is a child interface of SortedSet
Collection -> Set -> SortedSet -> NavigableSet

Duplicates are NOT allowed
Elements are stored in sorted order

Provides navigation methods to find closest matches for given elements
lower(e) – greatest element less than e
floor(e) – greatest element less than or equal to e
ceiling(e) – smallest element greater than or equal to e
higher(e) – smallest element greater than e
Supports descending order view via descendingSet()

Common implementations: TreeSet

6. Queue
It is child interface of Collection
Collection -> Queue -> Priority Queue and Blocking Queue

If we want to represent a group of individual objects prior to processing then we should go for Queue
Ex: before sending a mail all mail id’s we have to store somewhere and in which order we saved in the same order mail’s should be delivered (First in First out) for this requirement Queue concept is the best choice

## Note :
All the above interfaces
(Collection, List, Set, SortedSet, NavigableSet and Queue)
meant for representing a group of individual objects

7. Map is not the child interface of Collection.
If we want to represent a group of individual objects as key value pairs then should go for Map

Ex :
Roll No     Name
101         Durga
102         Ravi
103         Venkat

Both key and value are objects, duplicated keys are not allowed but values can be duplicated

8. SortedMap
It is the child interface of map

If we want to represent a group of key value pairs according to some sorting order of keys then we should go for SortedMap

9. NavigableMap
NavigableMap is a child interface of SortedMap

It maintains key-value pairs in sorted order of keys
It provides navigation methods to move through keys easily

Extra capabilities over SortedMap:
Get closest keys
lowerKey(), floorKey(), ceilingKey(), higherKey()

Traverse in both directions
descendingMap()

Fetch ranges easily
subMap(), headMap(), tailMap()

Implementation:
TreeMap is the main class that implements NavigableMap

## Comparable vs Comparator (Sorting)
Comparable:
Used for natural sorting
Method: compareTo()
Inside same class
Only one sorting order

Comparator:
Used for custom sorting
Method: compare()
Separate class
Multiple sorting orders possible

## Cursor
Used to iterate elements in collections

Types of Cursor:
1. Enumeration
Used for legacy classes (Vector, Hashtable)
Methods: hasMoreElements(), nextElement()

2. Iterator
Used for all collections
Methods: hasNext(), next(), remove()

3. ListIterator
Used only for List
Can move forward + backward
Methods: hasNext(), next(), hasPrevious(), previous(), add(), set(), remove()

## 2 Utility Classes
1. Collections
Utility methods for Collection objects (sorting, searching, etc)

2. Arrays
Utility methods for Array objects (sorting, searching, etc)

## Collection vs Collections
| Feature  | Collection                               | Collections                                                 |
| -------- | ---------------------------------------- | ----------------------------------------------------------- |
| Type     | Interface                                | Utility class                                               |
| Package  | `java.util`                              | `java.util`                                                 |
| Purpose  | Represents a group of objects            | Provides helper methods for collections                     |
| Used For | Storing/managing data                    | Sorting, searching, synchronizing, unmodifiable collections |
| Example  | `List`, `Set`, `Queue` extend Collection | `Collections.sort()`, `Collections.reverse()`               |

## Difference between List and Set
List:
Duplicates are allowed
Insertion order preserved

Set:
Duplicates are not allowed
Insertion order not preserved

## Collection Interface – Methods 
1. Add / Remove
add(Object o)
Adds a single element to the collection

2. addAll(Collection c)
Adds all elements from another collection

3. remove(Object o)
Removes a specific element

4. removeAll(Collection c)
Removes all elements present in the given collection

5. retainAll(Collection c)
Keeps only elements present in c, removes the rest

### Utility

6. clear()
Removes all elements from the collection

7. contains(Object o)
Checks if the element exists

8. containsAll(Collection c)
Checks if all elements of c exist

9. isEmpty()
Returns true if collection has no elements

10. size()
Returns number of elements

### Traversal / Conversion

11. toArray()
Converts collection to an array

12. iterator()
Returns an iterator to traverse elements one by one

### Why Collection can’t retrieve objects directly
Collection has no index
No guarantee of order
So no get() method

You can only access elements indirectly using:
Iterator
Enhanced for loop

## List Interface 
Because List is ordered & index-based, it supports get() and index operations

1. Adding elements

void add(int index, Object o)
→ Inserts element at given index, shifts others right

boolean addAll(int index, Collection c)
→ Inserts all elements of c starting at index

2. Retrieving & removing

Object get(int index)
→ Retrieves element at given index 
(This is why List supports retrieval, Collection doesn’t)

Object remove(int index)
→ Removes element at index and returns it

3. Updating

Object set(int index, Object new)
→ Replaces element at index
→ Returns old element

4. Searching

int indexOf(Object o)
→ Index of first occurrence of o

int lastIndexOf(Object o)
→ Index of last occurrence of o

5. Traversal

ListIterator listIterator()
→ Bidirectional traversal (forward + backward)
→ Can add, remove, replace during iteration



