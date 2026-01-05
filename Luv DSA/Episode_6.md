# Arrays and Size limits for Global and Local Arrays

## 1D arrays
int a[n]
double d[n]
char c[n]

## 2D arrays
int a[n][m]

## Arrays memory
int n = 1e7;      // 10,000,000
int a[n];        // array allocated on stack
a[n-1] = 7;
cout << a[n-1]; //segmentation fault

Till 1e5 it will support locally

Till 1e7 it will support globally
const int n = 2e7; 
int a[n];

## Taking input
int n, m;
cin>>n>>m;
int arr[n][m];
for(int i=0;i < n; i++){
    for(int j=0; j< m; j++){
        cin>>arr[i][j];
    }
}

## Local vs Global Arrays
### Local Arrays (Stack):
Stored on the stack.
Limited size due to tack space (e.g., ~8 MB)
Risk of tack overflow if too large.

### Global Arrays (Data/BSS Segments):
Stored in the data/BSS segments.
Not limited by stack size, can be much larger
