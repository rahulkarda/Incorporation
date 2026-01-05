# Nesting In Vectors

void printVec(vector <pair < int , int >> v){
    cout << "size: " << v.size() << endl;
    for(int i = 0; i < v.size(); ++i){
        cout << v[i].first << " "<< v[i].second;
    }
    cout << endl;
}

int main(){
    vector < pair < int, int >> v;
    printVec(v);
    int n;
    cin >> n;
    for(int i = 0; i < n; ++i){
        int x,y;
        cin >> x>>y;
        v.push_back({x,y});
    }
    printVec(v);
    v.pop_back();
    //Copying vector
    vector<int> v2 = v; //O(n)
    vector<string> v3;
    int n;
    cin>>n;
    for(int i =0; i < n; i++){
        string s;
        cin>>s;
        v.push_back(s);
    }
}

## Array of Vectors [No of rows fixed, columns dynamic]
int main(){
    int N;  // Declare variable N
    cin >> N;  // Input the value of N
    vector<int> v[N];  // Create an array of vectors (size N)
    
    for(int i = 0; i < N; ++i){  // Outer loop iterates from 0 to N-1
        int n;  // Declare variable n to store the size of each vector
        cin >> n;  // Input the value of n
        
        for(int j = 0; j < n; ++j){  // Inner loop iterates from 0 to n-1
            int x;  // Declare variable x to store individual elements for each vector
            cin >> x;  // Input the value of x
            v[i].push_back(x);  // Add x to the ith vector using push_back()
        }
    }
}

## Vector of Vectors [Both rows and columns dynamic]
int main(){
    int N;
    cin >> N;  // Read the number of vectors

    vector<vector<int>> v;  // Declare a 2D vector (vector of vectors)
    
    for(int i = 0; i < N; ++i){  // Outer loop: iterate N times (for each vector)
        int n;
        cin >> n;  // Read the size of the current vector
        
        vector<int> temp;  // Create a temporary vector to store the current vector's elements
        
        for(int j = 0; j < n; ++j){  // Inner loop: iterate 'n' times to fill the current vector
            int x;
            cin >> x;  // Read the value of x
            temp.push_back(x);  // Add the value of x to the current vector (temp)
        }

        v.push_back(temp);  // Add the completed vector (temp) to the 2D vector v
    }

    // After the vectors are created and populated, we print each one
    for(int i = 0; i < N; ++i){  // Loop over each vector in the 2D vector v
        printVec(v[i]);  // Print the i-th vector using the printVec function
    }
}
