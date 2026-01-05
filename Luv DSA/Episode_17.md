# Recursion

void func(int n){
    if(n==0) return;
    cout << n << " ";
    func(n-1);
} // will give 5 4 3 2 1

void func(int n){
    if(n==0) return;
    func(n-1);
    cout << n << endl;
} // will give 1 2 3 4 5

int main (){
    func(5);
}
## Recursion uses the call stack, deep recursion can cause stack overflow

## Factorial of N
int fact(int n){
    if(n==0) return 1;
    return fact(n-1) * n;
}

int main(){
    int n;
    cin>>n;
    cout << fact(n);
}

### Calculating Time Complexity
1. No of function calls
2. What is complexity of each function