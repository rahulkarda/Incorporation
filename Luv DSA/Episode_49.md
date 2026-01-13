# 6 Amazing BIT Manipulation Tricks 

## Check even / odd
n & 1 -> 0 if even

## Multiply/Divide by 2
n>>1 //Divide by 2
n<<1 //Multiply by 2

## Prints each uppercase letter with its ASCII binary

for(char c = 'A'; c <= 'Z'; ++c){
    cout << c << endl;
    printBinary(int(c));
}

## Prints each lowercase letter with its ASCII binary
for(char c = 'a'; c <= 'z'; ++c){
    cout << c << endl;
    printBinary(int(c));
}

## Convert to Uppercase/Lowercase
c = c^32;

char A = 'A';
char a = A | (1<<5) [Setting the 5th bit (0-indexed from LSB) of an uppercase ASCII letter converts it to lowercase]
cout << a; //a
cout << a & (~(1<<5)); //A
cout<< char('C' | ' '); //c [Doing OR of an uppercase letter with ' ' effectively converts it to lowercase]
cout<< char('c' & '_'); //C [Doing AND of a lowercase letter with '_' effectively converts it to uppercase]

## Clear LSB 
If n is your number:
n = n & (n - 1);

## Clear all bits from 0 to i (inclusive)
int b = a & (~((1 << (i+1)) - 1));

## Check for power of 2
If n is a power of 2, then n & (n-1) = 0
bool isPowerOf2(int n) {
    return n > 0 && (n & (n-1)) == 0;
}

## Bits Reversal
Least significant bit (LSB) becomes the most significant bit (MSB)
uint32_t reverseBits(uint32_t n) {
    uint32_t res = 0;
    for (int i = 0; i < 32; i++) {
        res <<= 1;           // shift result left
        res |= (n & 1);      // copy LSB of n to result
        n >>= 1;             // shift n right
    }
    return res;
}





