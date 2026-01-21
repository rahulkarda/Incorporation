# All Sieve Concepts in ONE Medium Hard Question

## Problem
Alex has started hacking websites, and also started learning encryption and decryption of messages. Once he faced an interesting issue, where he needs to decrypt the message in a different way
Initially, he will be given an array A of N integers, and has to decrypt Q messages. In each message he will get an integer X, and if X can be converted into product of two different or same prime numbers, then the real message is "YES" (without quotes), otherwise the message is "NO" (without quotes)
To convert X, he can choose one element from array say Y (X should be divisible Y), and can divide X by Y any number of times (till X is divisible by Y). Help Alex in decrypting the messages

Input Format:
First line will contain an integer N and Q,, denoting the number of elements in the array and number of encrypted messages respectively
Next line will contain N space-separated integers representing the elements of the array
In next Q lines, each line will contain an integer X , representing an encrypted message

Output Format:
For each encrypted message, output the decrypted message in new line

## Observation
Product of first 7 primes = 510510 < 10^6
Product of first 8 primes = 9699690 > 10^6

So:
Maximum distinct prime factors for any number < 10^6 is 7

Conclusion:
Any number < 10^6 cannot have 8 or more distinct prime factors
Hence, number of distinct prime factors < 10
In practice, it’s actually ≤ 7

### Why this matters in code
This fact is often used to:
Optimize prime factorization
Store prime factors efficiently
Use bitmasks or small arrays
Justify constraints in sieve-based solutions

