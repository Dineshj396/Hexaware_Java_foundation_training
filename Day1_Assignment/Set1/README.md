# Set 1 - Retail Order Desk

## Console Outputs

### Task 1

Loaded: 10
CSV Linear idx: 6 Amt: 620.0
CSV Binary idx: 6 Amt: 620.0
50k Linear idx=49499 time=412500ns
50k Binary idx=49499 time=2800ns
Diff: Linear O(n), Binary O(log n)


### Task 2

Init: [250.0, 900.0, 120.0, 750.0, 500.0]
Pass 1: [900.0, 250.0, 750.0, 500.0, 120.0]
Pass 2: [900.0, 750.0, 500.0, 250.0, 120.0]
Pass 3: [900.0, 750.0, 500.0, 250.0, 120.0]
Bubble O(n^2): 185.42ms
Merge O(nlogn): 2.15ms
BuiltIn: 1.12ms


### Task 3

OK: 1001
OK: 1002
Dup: 1003
OK: 1004
Dup: 1005
OK: 1006
Time: O(n), Space: O(n)


### Task 4

MyStack Undo: Edit2
MyQueue: Ord1
MyQueue: Ord2
BuiltIn Undo: Edit2
BuiltIn Q: Ord1
BuiltIn Q: Ord2
Custom=fixed size, BuiltIn=dynamic size


### Task 5

Greedy 786: 7 notes
Coins {4,3,1} Amt 6 -> Greedy: 3
Coins {4,3,1} Amt 6 -> DP: 2
