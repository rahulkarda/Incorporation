# Pairs and Vectors

## Pairs
pair < int , string > p;
p = make_pair(1,"abc"); // Method1 to assign pair
p = {2,"qwe"}; // Method 2 to assign pair

pair <int , string > &p1 = p;
p1.first = 3;
cout << p.first << " " << p.second; 

pair < int , string > p2;
cin>>p2.first;

### Pair to maintain relation between arrays
pair < int, int > p_array[3];
p_array[0] = {1,2};
p_array[1] = {2,3};
p_array[2] = {3,4};
swap(p_array[0], p_array[3]);
for(int i =0; i<3; i++){
    cout << p_array[i].first << " " << p_array[i].second;
}

## Vectors
vector<int> v;

void printVec(vector<int> v){
    cout << "size: " << v.size() << endl;
    for(int i = 0; i < v.size(); ++i){
        // v.size() - O(1)
        cout << v[i] << " ";
    }
    cout << endl;
}

int main(){
    vector<int> v;
    int n;
    cin >> n;
    for(int i = 0; i < n; ++i){
        int x;
        cin >> x;
        v.push_back(x);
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
