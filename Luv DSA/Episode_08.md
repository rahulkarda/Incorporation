# Pointers - Memory Allocation, Arrays and Pointers, Double pointers, Passing pointers in Functions

## Stores address
int x
int *p_x
p_x = &x

## * means value at p_x
x     ->   4           // x holds the value 4
p_x   ->  &x           // p_x holds the address of x
*p_x  ->   4           // Dereferencing p_x gives the value at the address (which is the value of x)

## Pointer decay
int a[10];
cout << a;     // Prints the address of a[0], since a decays to &a[0]
cout << &a[0]; // Also prints the address of a[0]

## Double pointer
int x = 5;
int *p1 = &x;   // p1 is a pointer to x
int **p = &p1;  // p is a pointer to p1, which holds the address of x

x        → value
p_x      → address of x
*p_x     → value of x
p_p_x    → address of p_x
*p_p_x   → address of x
**p_p_x  → value of x

int x = 4;            // normal integer
    int *p_x = &x;        // pointer to x

    cout << "Addr x: " << &x << endl;        // address of x
    cout << "Val p_x: " << p_x << endl;      // address stored in p_x
    cout << "Val *p_x: " << *p_x << endl;    // value at address p_x (x)

    *p_x = 5;             // change x using pointer
    cout << "x: " << x << endl;

    cout << "p_x + 1: " << p_x + 1 << endl;  // pointer arithmetic (moves by sizeof(int))

    int **p_p_x = &p_x;   // pointer to pointer

    cout << "Addr p_x: " << &p_x << endl;        // address of p_x
    cout << "Val p_p_x: " << p_p_x << endl;      // address stored in p_p_x
    cout << "Val *p_p_x: " << *p_p_x << endl;    // value of p_x
    cout << "Val **p_p_x: " << **p_p_x << endl;  // value of x


int a[10];        // array of 10 ints
    a[0] = 2;
    a[1] = 4;

    cout << "a: " << a << endl;            // base address of array
    cout << "&a[0]: " << &a[0] << endl;    // address of first element
    cout << "*a: " << *a << endl;          // value at a[0]

    cout << "a + 1: " << a + 1 << endl;    // address of next element
    cout << "&a[1]: " << &a[1] << endl;    // same as a+1
    cout << "*(a+1): " << *(a + 1) << endl;// value at a[1]


