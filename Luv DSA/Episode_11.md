# Why Print answer modulo 10^9+7

Modulo = overflow control + math correctness
10^9+7 = prime + safe + fast

## Modulo Formulas

Addition
(a + b) % M = ((a % M) + (b % M)) % M

Subtraction
(a − b) % M = ((a % M − b % M) + M) % M

Multiplication
(a × b) % M = ((a % M) × (b % M)) % M

Division (using modular inverse)
(a / b) % M = (a × b⁻¹) % M

Modular Inverse (prime M)
b⁻¹ % M = b^(M − 2) % M

Power (fast exponentiation)
(a^n) % M

Factorial
fact[n] = (n × fact[n−1]) % M

nCr (using factorials)
nCr = fact[n] / (fact[r] × fact[n−r])

nCr (with modular inverse)
nCr = (fact[n] × invFact[r] × invFact[n−r]) % M

Negative modulo handling
(x % M + M) % M

### We use 10^9+7 because it’s prime, so every number has a multiplicative inverse, allowing safe division using Fermat’s Little Theorem
