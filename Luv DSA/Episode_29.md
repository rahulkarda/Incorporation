# Nesting in STL Maps and Sets with Example Questions

## Map from pair of strings (fn, ln) to a vector of integers
    map<pair<string, string>, vector<int>> m;
    int n;
    cin >> n;
    for (int i = 0; i < n; ++i) {
        string fn, ln;
        int ct;
        cin >> fn >> ln >> ct;
        for (int j = 0; j < ct; ++j) {
            int x;
            cin >> x;
            m[{fn, ln}].push_back(x);
        }
    }
    // Iterate over the map and print the data
    for (auto &pr : m) {
        auto &name_pair = pr.first;
        auto &vec = pr.second;
        cout << name_pair.first << " " << name_pair.second << ": ";
        for (int val : vec) {
            cout << val << " ";
        }
        cout << "\n";
    }