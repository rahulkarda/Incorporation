# Merge Sort & Selection Sort

## Selection Sort
Selection sort repeatedly selects the minimum element from the unsorted part of the array and swaps it with the first unsorted position, fixing one element per iteration 

for (int i = 0; i < n; i++) {
    int minIndex = i;

    for (int j = i + 1; j < n; j++) {
        if (a[j] < a[minIndex]) {
            minIndex = j;
        }
    }

    swap(a[i], a[minIndex]);
}

## Merge Sort
Merge sort recursively divides the array until single elements, then merges two sorted halves using two pointers

void mergeSort(vector<int>& a, int l, int r) {
    if (l >= r) return;

    int mid = l + (r - l) / 2;

    mergeSort(a, l, mid);
    mergeSort(a, mid + 1, r);
    merge(a, l, mid, r);
}

void merge(vector<int>& a, int l, int mid, int r) {
    int i = l, j = mid + 1;
    vector<int> temp;

    while (i <= mid && j <= r) {
        if (a[i] <= a[j])
            temp.push_back(a[i++]);
        else
            temp.push_back(a[j++]);
    }

    while (i <= mid) temp.push_back(a[i++]);
    while (j <= r) temp.push_back(a[j++]);

    for (int k = l; k <= r; k++)
        a[k] = temp[k - l];
}




### Stability in Sorting
A sorting algorithm is stable if:
Two elements with the same value
Appear in the same order after sorting as they were before

Algorithm	Stable?
Bubble Sort	- Yes
Insertion Sort - Yes
Merge Sort - Yes
Selection Sort -  No
Quick Sort - No (default)
Heap Sort -  No