# Stacks & Queues: C++ STL

## Stacks - Balanced Paranthesis, Next Greater Element
## Queue - BFS, Graphs

## Stack
LIFO - Last In First Out
Opeerations - push, pop, top

stack < int > s;
s.push(1);
s.push(2);
s.push(3);
while(!s.empty()){
    cout << s.top() << endl;
    s.pop();
}

## Queue 
FIFO - First In First Out
Operations - push, pop, front

queue < string > q;
q.push("abc");
q.push("efg");
q.push("hfs");
while(!q.empty()){
    cout << q.front() << endl;
    q.pop();
}
