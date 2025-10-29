#include <iostream>
#include <algorithm>
#include <vector>

int main() {
    int n;
    
    std::cout << "Enter the number of elements in the array: ";
    std::cin >> n;
    
    if (n <= 0) {
        std::cout << "Array size must be positive." << std::endl;
        return 1;
    }
    
    std::vector<int> arr(n);
    
    std::cout << "Enter " << n << " integers: ";
    for (int i = 0; i < n; i++) {
        std::cin >> arr[i];
    }
    
    std::cout << "Original array: ";
    for (int i = 0; i < n; i++) {
        std::cout << arr[i] << " ";
    }
    std::cout << std::endl;
    
    // Sort the array in ascending order
    std::sort(arr.begin(), arr.end());
    
    std::cout << "Sorted array (ascending): ";
    for (int i = 0; i < n; i++) {
        std::cout << arr[i] << " ";
    }
    std::cout << std::endl;
    
    return 0;
}