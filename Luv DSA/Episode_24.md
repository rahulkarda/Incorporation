# How to write Iterators Code in Short in C++ STL

## Need to use C++11 for these features

## Range based loops
for(int value : v){
    cout << value << endl;
}

int main() {
    vector<int> v = {2, 3, 5, 6, 7};

    // Using index
    for (int i = 0; i < v.size(); ++i) {
        cout << v[i] << " ";
    }
    cout << endl;

    // Using iterator
    vector<int>::iterator it;
    for (it = v.begin(); it != v.end(); ++it) {
        cout << (*it) << " ";
    }
    cout << endl;

    // Using range-based for loop
    for (int value : v) {
        cout << value << " ";
    }
    cout << endl;

}

## Use References to get actual values
    for (int &value : v) {
        value++;
    }
    for (int &value : v) {
        cout << value << " ";
    }
    cout << endl;

## Vector of pair
vector < pair < int , int >> v;
for (pair < int,int > &value : v) {
        cout << value.first << " "<< value.second;
    }

## Auto keyword 
auto a = 1; //dynamically determines datatype
cout << a;

vector < pair < int, int >> v_p = {{1, 2}, {2, 3}};

    for (auto &value : v_p) {
        cout << value.first << " " << value.second << endl;
    }
    auto a = 1.0;
    cout << a << endl;