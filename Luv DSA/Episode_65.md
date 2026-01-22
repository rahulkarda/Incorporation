# Solve These Questions for Good BIT Manipulation Intuition

## Problem
Monk loves cycling. He wants to buy his favorite bicycle costing P dollars. But his father won’t give him the money so easily as he wants Monk to understand the importance of money. So they made a deal.
Monk starts with Zero dollars in his piggybank. On each day, Monk will go to another city where God of Money lives, and will get as much as dollars he wants from him.

At the end of each day, Monk brings the piggybank to his father, who counts the money in the piggybank and deposits as much more money as the amount that is present in the piggybank, which eventually doubles the amount in piggybank. As a result, the money in the piggybank keeps growing. Note that, his father does not deposit any money if the piggybank is empty.
Monk wants to ask God of Money for as minimum dollars as possible. Find the minimum dollars that Monk has to ask from God of Money, so that he has exactly P dollars in his piggybank, irrespective of the number of days he takes.

Input:
The first line consists of integer T. T testcases follow. The first line of each testcase consists of an integer P, denoting the cost of the bicycle.

Output:
For each testcase, print the answer in a single line.

## Approach
Key Insight:
Instead of thinking forward (adding & doubling), think backwards from P to 0

Reverse Process
At the end of each day, the money doubles
So in reverse:
If current amount is even, it must have come from P / 2
If current amount is odd, Monk must have asked 1 dollar that day to make it even, then it was doubled

So the reverse rules are:
If P is even → P = P / 2
If P is odd  → ask 1 dollar, then P = (P - 1) / 2
Every time P is odd, Monk is forced to ask 1 dollar

What does this mean?
The number of times P is odd during this process
= number of 1s in the binary representation of P

Final Answer
Minimum dollars Monk has to ask = Number of set bits (1s) in binary representation of P

Example
P = 13
Binary of 13 = 1101
Number of 1s = 3
Minimum dollars asked = 3

## Code 
int main() {
	int t;
	cin>>t;
	while(t--){
		long long n;
		cin>>n;
		cout<< __builtin_popcountll(n)<<endl;
	}
	return 0;
}

## Number of bits in N = ⌊log2​(N)⌋+1
Apply this to 10^5
log2(100000) = 16.6 + 1 = 17 
10^5 needs 17 bits in binary

## Problem
You are given an integer such that the XOR of two integers is . In short (⊕ denotes the bitwise the XOR operation)
Out of all possible pairs of and , you must find two integers such that their product is maximum

Let us define L(A) as the length of in its binary representation. Then, L(A) <= L(C) and L(B) <= L(C)

Input format 
A single integer representing C (0<=C<=10^5)

Output format 
Print the maximum product you can achieve under the given conditions

## Approach
Explanation 
Bits where C = 0 → both A and B must be 1
Bits where C = 1 → one goes to A, the other to B
Enumerate all subsets of set bits
Choose the distribution giving maximum product

## Code
int main() {
    int C;
    cin >> C;

    // Number of bits in C
    int bit_ct = (int)log2(C) + 1;

    int a = 0, b = 0;
    vector<int> set_bits;

    // Separate set and unset bits of C
    for (int i = 0; i < bit_ct; i++) {
        if (C & (1 << i)) {
            set_bits.push_back(i);
        } else {
            a |= (1 << i);
            b |= (1 << i);
        }
    }

    long long ans = -1;

    int sz = 1 << set_bits.size();

    // Try all distributions of set bits
    for (int mask = 0; mask < sz; mask++) {
        int a_copy = a;
        int b_copy = b;

        for (int j = 0; j < (int)set_bits.size(); j++) {
            if (mask & (1 << j)) {
                a_copy |= (1 << set_bits[j]);
            } else {
                b_copy |= (1 << set_bits[j]);
            }
        }

        ans = max(ans, 1LL * a_copy * b_copy);
    }

    cout << ans << endl;
    return 0;
}