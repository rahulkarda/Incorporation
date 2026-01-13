# PLAYING WITH BITS | Set, Unset, Count Bits 

## Prints the binary representation of num from bit 10 to bit 0
void printBinary(int num){
    for(int i = 10; i >= 0; --i){
        cout << ((num >> i) & 1);
    }
    cout << endl;
}

## Least Significant Bit and Most Significant Bit
0th bit - LSB
Nth bit in (N bit no.) - MSB

## Set and Unset Bit
Set bit - 1
Unset bit - 0

## Check a bit (using &)
Check if k-th bit is set:
if (x & (1 << k))

## For any n:
2^n  = 1 followed by n zeros
2^n - 1 = n ones (all 1s)

## Set a bit (using |)
x = x | (1 << k);

## Clear a bit (using &)
Clear k-th bit:
x = x & ~(1 << k);

## Toggle a bit (using ^)
x = x ^ (1 << k);

## Set Bit Count
int cnt = 0;
for(int i=0;i<32;i++){
    if(x & (1<<i)) cnt++;
}
### Built-in
__builtin_popcount(x);        // int
__builtin_popcountll(x);      // long long

### Brian Kernighan Trick → O(no. of set bits)
int cnt = 0;
while(x){
    x = x & (x-1);
    cnt++;
}
#### Time Complexity: 
Actual TC: O(number of set bits)
Worst case: O(log n) (when all bits are 1)
Best case: O(1) (when n = 0)

There is a optimized approach using DP in O(n) 


