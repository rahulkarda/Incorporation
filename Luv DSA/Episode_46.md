# Binary Numbers and Bits Basics

## Binary numbers
Base-2 numbers using 0 and 1.
Each bit = power of 2.

Example: 5 = 101₂ (1*4 + 0*2 + 1*1)

## Binary Operators (AND, OR, XOR)
A B | AND OR XOR
---------------
0 0 |  0   0   0
0 1 |  0   1   1
1 0 |  0   1   1
1 1 |  1   1   0

### Explanation:
AND (&) is 1 only if both bits are 1
OR (|) is 1 if at least one bit is 1
XOR (^) is 1 if bits differ, 0 if same bits

### NOT (!)
A | NOT
------
0 |  1
1 |  0

### Left Shift and Right Shift
These are bitwise shifts on multi-bit numbers, so for single bits:
Left shift (A << 1): shifts bits left, adds 0 on right → single bit 0 becomes 0, 1 becomes 0 (lost bit)
Right shift (A >> 1): shifts bits right, adds 0 on left → single bit 0 becomes 0, 1 becomes 0 (lost bit)

Left Shift Example
3<<1 
11 -> 110
3<<2
11 -> 1100

Right Shift Example
3>>1
11 -> 1
6>>1
110 -> 11

### Maximum number stored by int (32 bits)
4 bits -> 2 * 2 * 2 * 2 (0/1 choice)
0-15 can be stored (0000,1111)
2^4 - 1 can be stored in 4 bits

32 bits -> 2^32 (0/1 choices)
2^32 - 1 can be stored in int

## Left Shift Trick to Calculate Multiplication by Powers of Two
Left shifting a number by k bits is equivalent to multiplying that number by 2^k
x << k = x*2^k
1 << n = 2^n
2<<1 -> 4 

## Signed vs Unsigned int
| Concept             | Signed int                     | Unsigned int                 |
| ------------------- | ------------------------------ | ---------------------------- |
| Range (32-bit)      | (-2^{31}) to (2^{31} - 1)      | (0) to (2^{32} - 1)          |
| Can store negative? | Yes                            | No                           |
| Overflow behavior   | Undefined or wraps to negative | Wraps around modulo (2^{32}) |

cout << INT_MAX << endl; //max int value
int a = (1LL << 32) - 1; //without LL it will overflow
cout << a << endl;
cout << (1LL << 31) - 1 << endl; //will be equal to INT_MAX as 1 bit is reserved for sign
unsigned int b = (1 << 32) - 1; //will be double of INT_MAX
cout << b << endl;





