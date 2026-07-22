#include <iostream>
#include <thread>
#include <atomic>
#include <Windows.h>
using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 4;

atomic<int> global_count(0);
//atomic_flag spinlock = ATOMIC_FLAG_INIT;

void count_neighbors_thread_func(int* arr, size_t left, size_t right) {
    int local_count = 0;
    for (size_t i = left; i < right; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            local_count++;
        }
    }
    if (local_count == 0) return;

    //while (spinlock.test_and_set()) {
    //    Sleep(0);
    //}

    global_count += local_count; 

    //spinlock.clear();
}

int count_parallel(int* arr) {
    global_count.store(0);
    //spinlock.clear();
    thread threads[NTHREADS - 1]{};
    size_t chunk = COUNT / NTHREADS;

    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i] = thread(count_neighbors_thread_func, arr, chunk * i, chunk * (i + 1));
    }
    count_neighbors_thread_func(arr, chunk * (NTHREADS - 1), COUNT);
    for (size_t i = 0; i < NTHREADS - 1; ++i) {
        threads[i].join();
    }
    return global_count.load(); // load(): Это безопасный, атомарный способ прочитать значение из std::atomic.
}

int count_nonparallel(int* arr) {
    int count{};
    for (size_t i = 1; i < COUNT - 1; ++i) {
        if (arr[i - 1] == arr[i + 1]) {
            count++;
        }
    }
    return count;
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
    int arr[COUNT]{};
    srand(time(0));
    init_array(arr);
    print_array(arr);

    cout << "--- Non-parallel ---\n";
    int non_parallel_result = count_nonparallel(arr);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (spin-lock with atomic_flag) ---\n";
    int parallel_result = count_parallel(arr);
    cout << "Aggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Non-parallel result = " << non_parallel_result << '\n';
    cout << "Parallel result     = " << parallel_result << '\n';
    cout << "================================\n";

    cin.get();
    return 0;
}