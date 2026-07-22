#include <iostream>  
#include <future>    
#include <ctime>     
using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 4;

int count_neighbors_task_func(int* arr, size_t left, size_t right) {
    int local_count = 0;
    for (size_t i = left; i < right; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            local_count++;
        }
    }
    return local_count;
}

int count_parallel(int* arr) {
    future<int> futures[NTHREADS - 1];
    size_t chunk = COUNT / NTHREADS;

    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        futures[i] = async(launch::async, count_neighbors_task_func, arr, chunk * i, chunk * (i + 1));
    }

    int global_count = count_neighbors_task_func(arr, chunk * (NTHREADS - 1), COUNT);

    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        global_count += futures[i].get();
    }
    return global_count;
}

void init_array(int* arr) {
    for (size_t i = 0; i < COUNT; ++i) {
        arr[i] = rand() % 20;
    }
}

void print_array(int* arr) {
    cout << "Generated array:\n";
    for (size_t i = 0; i < COUNT; ++i) {
        cout << arr[i] << " ";
    }
    cout << "\n\n";
}

int main()
{
    int arr[COUNT];
    srand(time(0));
    init_array(arr);
    print_array(arr);
    cout << "--- Non-parallel ---\n";
    int non_parallel_result = count_neighbors_task_func(arr, 0, COUNT);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (std::async & std::future) ---\n";
    int parallel_result = count_parallel(arr);
    cout << "Aggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Sequential result = " << non_parallel_result << '\n';
    cout << "Parallel result   = " << parallel_result << '\n';
    cout << "================================\n";

    cin.get();
    return 0;
}

