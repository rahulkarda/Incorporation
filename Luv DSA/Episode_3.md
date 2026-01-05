# Overflow, Precision Errors, Calculation Order

## Calculation happens in higher data type
cout << 5/2 //2
cout << 5/2.0 //2.5

int a = 5/2; //a=2
double b = 5/2; //b=2
double c = 5/2.0; //c=2.5

## Operator Precedence
cout << 7 / 2* 3; //9
cout<< 3 * 7 / 2; //10

## Ranges
-10^9 < int < 10^9
-10^12 < long int < 10^12
-10^18 < long long int < 10^18
−10^38  < float  < 10^38
−10^308 < double < 10^308
float   → exact only up to ~10^7
double  → exact only up to ~9×10^15 (2^53)

cout << 100000 * 100000; //will pring wrong output as out of int range (integer overflow)

## Storing int max
int mx = INT_MAX;
cout<< mx; //2147483648

            INT_MIN < int < INT_MAX
        ↑                               ↓
        |                               |
        ─────────────────────────────────
                    +1

## Prevent Overflow
Multiply by 1LL
cout << 100000 * 1LL * 100000; //10000000000

## fixed keyword (to prevent scientific notation in C++)
double x = 123456789.0;
cout << x; //1.23457e+08
cout << fixed << x; //123456789.000000

## Controlling decimal places with setprecision
cout << fixed << setprecision(2) << x; //123456789.00

## Largest exact integer in double
2^53 = 9,007,199,254,740,992

double d = 1e15;
cout << fixed << setprecision(0) << d << endl;
d = 1e16;
cout<< fixed << setprecision(0) << d+1; //precision gone after 15 digits




