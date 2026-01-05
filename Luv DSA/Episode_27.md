# SET, UNORDERED SET & MULTISET 

## Set
Ordered collection of unique elements
Implemented using balanced BST (Red–Black Tree)
Elements sorted automatically
No duplicates allowed

void print(set<string> &s){
    for(string value : s){
        cout << value << endl;
    }
    for(auto it = s.begin(); it != s.end(); it++){
        cout<< *it << endl;
    }
}

set<string> s;
s.insert("abc"); //O(log n)
s.insert("xyz");
s.insert("dgc");
auto it = s.find("abc"); // O(log n)
print(s);
if(it!=s.end()){
    cout << *it;
}
s.erase(it);
s.erase("dgc");

## Problem -
Given N strings
Print unique strings in lexographical order
N <= 10^5
|S| <= 100000

set<string> s;
int n;
cin>>n;
for(int i =0; i < n; i++){
    string str;
    cin>>str;
    s.insert(str);
}
for(auto value : s ){
    cout<< value << endl;
}

## Unordered set
Unordered collection of unique elements
Implemented using hash table
No duplicates allowed
Fast average access (O(1) average)

unordered_set<int> us;
us.insert(5);
us.insert(1); //O(1)
us.insert(5);  // ignored

## Problem - 
Given N strings and Q queries
In each query, you are given a string. Print yes if string is present else print no
N <= 10^5
|S| <= 100
Q <= 10^6

unordered_set<string> s;
int n;
cin >> n;
for(int i = 0; i < n; i++){
    string str;
    cin>>str;
    s.insert(str);
}
int q;
cin>>q;
while(q--){
    string st;
    cin>>st;
    if(s.find(st) != s.end()){
        cout<<"yes";
    }else{
        cout<<"no";
    }
}

## Multiset
Ordered collection but allows duplicates
Implemented using balanced BST
Elements sorted automatically

multiset<int> ms;
    ms.insert(5); //O(log n)
    ms.insert(1);
    ms.insert(5);
    ms.insert(1);
    for (auto it = ms.begin(); it != ms.end(); it++) {
        cout << *it << endl;
    }
    
    auto it = ms.find(5);
    if (it != ms.end()) {
        ms.erase(it); // erase one 5
    }
    ms.erase(1); //deletes all 1
    cout << "After erase:\n";
    for (auto it = ms.begin(); it != ms.end(); it++) {
        cout << *it << endl;
}

