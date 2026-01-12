# Power of XOR Operator

## Properties of XOR
x^x = 0
x^0 = x
x^y^z = x^z^y = z^y^x

## Swapping two numbers
int a = 4;
int b = 5;
a = a^b;
b = b^a; //b = b^(a^b) => a
a = a^b; //a = (a^b)^a => b

