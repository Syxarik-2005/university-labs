#include <iostream>
#include <future>
#include <functional>

using namespace std;

const size_t COUNT = 110;
const size_t NTHREADS = 4;

int count_nonparallel(int* arr) {
    int local_count = 0;
    for (size_t i = 1; i < COUNT - 1; ++i) {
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
        size_t left = chunk * i;
        size_t right = chunk * (i + 1);

        futures[i] = async(launch::async,
            [=]() -> int {
                int local_count = 0;
                for (size_t j = left; j < right; ++j) {
                    if (j > 0 && j < COUNT - 1) {
                        if (arr[j - 1] == arr[j + 1]) {
                            local_count++;
                        }
                    }
                }
                return local_count;
            }
        );
    }

    int global_count = 0;
    {
        size_t left = chunk * (NTHREADS - 1);
        size_t right = COUNT;
        int local_count = 0;
        for (size_t j = left; j < right; ++j) {
            if (j > 0 && j < COUNT - 1) {
                if (arr[j - 1] == arr[j + 1]) {
                    local_count++;
                }
            }
        }
        global_count = local_count;
    }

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
    setlocale(LC_ALL, "Russian");
    int arr[COUNT]{};
    srand(time(0));
    init_array(arr);
    print_array(arr);

    cout << "--- Non-parallel ---\n";
    int non_parallel_result = count_nonparallel(arr);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (std::async & lambda) ---\n";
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






























enum class ExecutionMode {
    Sequential,
    Parallel
};


int count_neighbors(int* arr, ExecutionMode mode) {

    auto core_logic = [arr](size_t left, size_t right) -> int {
        int local_count = 0;
        for (size_t i = left; i < right; ++i) {
            if (i > 0 && i < COUNT - 1) {
                if (arr[i - 1] == arr[i + 1]) {
                    local_count++;
                }
            }
        }
        return local_count;
        };

    if (mode == ExecutionMode::Sequential) {
        return core_logic(0, COUNT);
    }
    else {
        future<int> futures[NTHREADS - 1];
        size_t chunk = COUNT / NTHREADS;

        for (size_t i = 0; i < NTHREADS - 1; ++i) {
            futures[i] = async(launch::async, core_logic, chunk * i, chunk * (i + 1));
        }

        int global_count = core_logic(chunk * (NTHREADS - 1), COUNT);

        for (size_t i = 0; i < NTHREADS - 1; ++i) {
            global_count += futures[i].get();
        }
        return global_count;
    }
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
    int non_parallel_result = count_neighbors(arr, ExecutionMode::Sequential);
    cout << "Result: " << non_parallel_result << "\n\n";

    cout << "--- Parallel (std::async & lambda) ---\n";
    int parallel_result = count_neighbors(arr, ExecutionMode::Parallel);
    cout << "Aggregated result: " << parallel_result << "\n\n";

    cout << "================================\n";
    cout << "Final comparison:\n";
    cout << "Sequential result = " << non_parallel_result << '\n';
    cout << "Parallel result   = " << parallel_result << '\n';
    cout << "================================\n";

    cin.get();
    return 0;
}
