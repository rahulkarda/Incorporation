# Implement Upper Bound & Lower Bound with Binary Search

## Lower Bound
int lower_bound(vector<int> &v, int element) {
    int lo = 0, hi = v.size() - 1;

    while (hi - lo > 1) {
        int mid = (hi + lo) / 2;

        if (v[mid] < element) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }

    if (v[lo] >= element) {
        return lo;
    }
    if (v[hi] >= element) {
        return hi;
    }
    return -1;
}

## Upper Bound
int lower_bound(vector<int> &v, int element) {
    int lo = 0, hi = v.size() - 1;

    while (hi - lo > 1) {
        int mid = (hi + lo) / 2;

        if (v[mid] <= element) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }

    if (v[lo] > element) {
        return lo;
    }
    if (v[hi] > element) {
        return hi;
    }
    return -1;
}
