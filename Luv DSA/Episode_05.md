# C++ Strings, Getline, Big Numbers

## Strings
string str = "Hello"
cout << str[0] //H
cout << str.size(); //5

## Getline
int t;
cin >> t;
cin.ignore();  // Clear the newline character after integer input

while (t--) {
    string s;
    getline(cin, s);  // Reads a whole line including spaces
    cout << s << endl;
}

## Reversing string
string str_rev;
for (int i = str.size() - 1; i >= 0; --i) {
        str_rev.push_back(str[i]);  
}

## Check Palindrome
bool isPalindrome = true;
for (int i = 0; i < str.size() / 2; ++i) {
    if (str[i] != str[str.size() - 1 - i]) {
        isPalindrome = false;
        break;
    }
}

## Storing big numbers as string
Why use string instead of int / long long?
Numbers can be very large (10^5 digits)
They won’t fit in int, long long, or even __int128
So we read them as string

## String push_back vs String Concatenation
s.push_back('a') - O(1) 
s = s + 'a' - O(s.size()) [Creates a copy then add char 'a']





