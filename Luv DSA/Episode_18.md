# Digit Sum & Array Sum using Recursion

## Array Sum
int sumOfArr(int n, int a[]){
    if(n<0) return 0;
    return sumOfArr(n-1, a) + a[n];
}

int main(){
    int n;
    cin>>n;
    int a[n];
    for(int i =0;i < n; i++){
        cin>>a[i];
    }
    cout << sumOfArr(n-1,a);
}

Time : O(n)
Space : O(n)

## Digit Sum
int digitSum(int n){
    if(n==0) return 0;
    int lastdigit = n%10;
    return digitSum(n/10) + lastdigit;
}
int main(){
    int n;
    cin>>n;
    cout<< digitSum(n);
}

Time: O(log n)
Space: O(log n) 
