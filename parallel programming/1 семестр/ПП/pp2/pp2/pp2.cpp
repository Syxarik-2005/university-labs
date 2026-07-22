#include <iostream>
#include <thread>
#include <vector> 
using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 4;

int count_nonparallel(int* arr) {
    int count{};
    for (size_t i = 1; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            count++;
        }
    }
    return count;
}

void count_neighbors_thread_func(int* arr, size_t left, size_t right, int& result) {
    int local_count = 0;
    for (size_t i = left; i < right; ++i) {
        if (i > 0 && i < COUNT - 1) {
            if (arr[i - 1] == arr[i + 1]) {
                local_count++;
            }
        }
    }
    result = local_count;

    cout << "Thread ID: " << this_thread::get_id()
        << " | processes range [" << left << ", " << right << ")"
        << " | and found " << result << " elements.\n";
}

int count_parallel(int* arr) {
    thread threads[NTHREADS - 1]{};
    int local_counts[NTHREADS - 1]{};

    size_t chunk = COUNT / NTHREADS;

    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i] = thread(count_neighbors_thread_func, arr, chunk * i, chunk * (i + 1), ref(local_counts[i]));
    }

    int global_count = 0;
    count_neighbors_thread_func(arr, chunk * (NTHREADS - 1), COUNT, global_count);

    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i].join();
        global_count += local_counts[i]; 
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
    setlocale(LC_ALL, "Russian");
    int arr[COUNT]{};
    srand(time(0));
    init_array(arr);
    print_array(arr);

    cout << "--- Non-parallel ---\n";
    int non_parallel_result = count_nonparallel(arr);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (std::thread) ---\n";
    cout << "Master Thread ID: " << this_thread::get_id() << "\n";
    int parallel_result = count_parallel(arr);
    cout << "\nAggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Non-parallel result = " << non_parallel_result << '\n';
    cout << "Parallel result     = " << parallel_result << '\n';
    cout << "================================\n";

    return 0;
}